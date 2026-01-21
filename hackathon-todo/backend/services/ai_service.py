"""AI Service for Chat - Intent Detection and Tool Execution"""
import re
import json
from typing import Any, Dict, Optional
from sqlmodel import Session, select
from datetime import datetime

from models.task import Task
from models.user import User
from tools.mcp_tools import ToolName, TOOLS


class AIService:
    """Service to process user messages and execute appropriate tools"""

    def __init__(self, session: Session, user: User):
        self.session = session
        self.user = user

    def process_message(self, message: str) -> Dict[str, Any]:
        """
        Process user message, detect intent, execute tool, and return response
        T-010: AI ↔ Tool Integration
        T-011: Security Enforcement - User context validation
        """
        try:
            # Detect intent and extract parameters
            intent, params = self._detect_intent(message)

            if not intent:
                return {
                    "response": "I couldn't understand your request. Try asking me to create, update, delete, or list tasks.",
                    "tool": None,
                    "status": "failed"
                }

            # Execute the tool with user context (T-011)
            result = self._execute_tool(intent, params)

            # Generate response
            response = self._format_response(intent, result, params)

            return {
                "response": response,
                "tool": intent,
                "status": "success"
            }

        except Exception as e:
            return {
                "response": f"Error processing request: {str(e)}",
                "tool": None,
                "status": "error"
            }

    def _detect_intent(self, message: str) -> tuple[Optional[ToolName], Dict[str, Any]]:
        """Detect user intent and extract parameters from message"""
        message_lower = message.lower()

        # LIST_TASKS intent
        if any(word in message_lower for word in ["list", "show", "all tasks", "my tasks", "what", "what's my"]):
            return ToolName.LIST_TASKS, {}

        # ADD_TASK intent
        if any(word in message_lower for word in ["create", "add", "new task", "make", "i need"]):
            title = self._extract_title_from_create(message)
            if title:
                return ToolName.ADD_TASK, {"title": title}

        # DELETE_TASK intent
        if any(word in message_lower for word in ["delete", "remove", "done with", "get rid of"]):
            task_id = self._extract_task_id_from_message(message)
            if task_id:
                return ToolName.DELETE_TASK, {"task_id": task_id}

        # UPDATE_TASK intent
        if any(word in message_lower for word in ["update", "change", "mark", "complete", "finish"]):
            task_id = self._extract_task_id_from_message(message)
            if task_id:
                completed = "complete" in message_lower or "finish" in message_lower or "done" in message_lower
                return ToolName.UPDATE_TASK, {"task_id": task_id, "completed": completed}

        return None, {}

    def _extract_title_from_create(self, message: str) -> Optional[str]:
        """Extract task title from creation message"""
        patterns = [
            r"(?:create|add|new task|make)(?:\s+(?:a|the))?\s+(?:task\s+)?[to]{0,2}\s+(.+?)(?:\.|$|,)",
            r"(?:create|add|new task|make)\s+(.+?)(?:\.|$|,)",
            r"i need\s+(?:to\s+)?(.+?)(?:\.|$|,)",
        ]

        for pattern in patterns:
            match = re.search(pattern, message.lower())
            if match:
                title = match.group(1).strip()
                # Remove common suffixes
                title = re.sub(r"(?:please|thanks|now|today)$", "", title).strip()
                return title if title else None

        return None

    def _extract_task_id_from_message(self, message: str) -> Optional[int]:
        """Extract task ID from message"""
        # Look for explicit task ID: "task 1", "#1", etc
        match = re.search(r"(?:task\s+|#)(\d+)", message, re.IGNORECASE)
        if match:
            return int(match.group(1))

        # If no explicit ID, try to find the task by matching the title in the message
        # This handles: "delete the grocery task" -> finds task with "grocery" in title
        words = re.findall(r"\b[a-z]+\b", message.lower())
        for word in words:
            tasks = self.session.exec(
                select(Task).where(
                    (Task.user_id == self.user.id) &
                    (Task.title.ilike(f"%{word}%"))
                )
            ).all()
            if tasks:
                return tasks[0].id

        return None

    def _execute_tool(self, intent: ToolName, params: Dict[str, Any]) -> Any:
        """Execute the appropriate tool (T-010, T-011)"""
        if intent == ToolName.ADD_TASK:
            return self._tool_add_task(params)
        elif intent == ToolName.UPDATE_TASK:
            return self._tool_update_task(params)
        elif intent == ToolName.DELETE_TASK:
            return self._tool_delete_task(params)
        elif intent == ToolName.LIST_TASKS:
            return self._tool_list_tasks()

    def _tool_add_task(self, params: Dict[str, Any]) -> Dict[str, Any]:
        """Add new task (T-011: User context validation)"""
        title = params.get("title")
        description = params.get("description", "")

        task = Task(
            user_id=self.user.id,
            title=title,
            description=description or None,
            completed=False
        )
        self.session.add(task)
        self.session.commit()
        self.session.refresh(task)

        return {"task": task, "action": "created"}

    def _tool_update_task(self, params: Dict[str, Any]) -> Dict[str, Any]:
        """Update task (T-011: User context & ownership validation)"""
        task_id = params.get("task_id")
        task = self.session.exec(select(Task).where(Task.id == task_id)).first()

        if not task:
            raise ValueError(f"Task {task_id} not found")

        # Security: Verify ownership (T-011)
        if task.user_id != self.user.id:
            raise PermissionError(f"You don't have permission to update task {task_id}")

        # Update fields
        if "title" in params:
            task.title = params["title"]
        if "description" in params:
            task.description = params["description"]
        if "completed" in params:
            task.completed = params["completed"]

        task.updated_at = datetime.utcnow()
        self.session.add(task)
        self.session.commit()
        self.session.refresh(task)

        return {"task": task, "action": "updated"}

    def _tool_delete_task(self, params: Dict[str, Any]) -> Dict[str, Any]:
        """Delete task (T-011: User context & ownership validation)"""
        task_id = params.get("task_id")
        task = self.session.exec(select(Task).where(Task.id == task_id)).first()

        if not task:
            raise ValueError(f"Task {task_id} not found")

        # Security: Verify ownership (T-011)
        if task.user_id != self.user.id:
            raise PermissionError(f"You don't have permission to delete task {task_id}")

        self.session.delete(task)
        self.session.commit()

        return {"task_id": task_id, "action": "deleted"}

    def _tool_list_tasks(self) -> Dict[str, Any]:
        """List all user's tasks (T-011: User context validation)"""
        tasks = self.session.exec(
            select(Task).where(Task.user_id == self.user.id).order_by(Task.created_at.desc())
        ).all()

        return {"tasks": tasks, "count": len(tasks)}

    def _format_response(self, intent: ToolName, result: Any, params: Dict[str, Any]) -> str:
        """Format response based on tool execution result"""
        try:
            action = result.get("action", "")

            if intent == ToolName.ADD_TASK:
                task = result.get("task")
                return f"✅ Task created: \"{task.title}\""

            elif intent == ToolName.UPDATE_TASK:
                task = result.get("task")
                status = "completed" if task.completed else "reopened"
                return f"✅ Task updated: \"{task.title}\" ({status})"

            elif intent == ToolName.DELETE_TASK:
                task_id = result.get("task_id")
                return f"✅ Task {task_id} deleted"

            elif intent == ToolName.LIST_TASKS:
                tasks = result.get("tasks", [])
                count = result.get("count", 0)

                if count == 0:
                    return "📭 You have no tasks yet. Create one to get started!"

                task_list = "\n".join(
                    f"• {i+1}. {task.title}" + (" ✓" if task.completed else "")
                    for i, task in enumerate(tasks)
                )
                return f"📋 Your tasks ({count}):\n{task_list}"

            return "Done"

        except Exception as e:
            return f"Error: {str(e)}"
