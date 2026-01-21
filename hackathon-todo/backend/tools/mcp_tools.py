"""MCP Tool Definitions for Task Management"""
from enum import Enum
from typing import Literal

class ToolName(str, Enum):
    ADD_TASK = "add_task"
    UPDATE_TASK = "update_task"
    DELETE_TASK = "delete_task"
    LIST_TASKS = "list_tasks"

# Tool Schemas
TOOLS = {
    "add_task": {
        "description": "Create a new task",
        "parameters": {
            "type": "object",
            "properties": {
                "title": {
                    "type": "string",
                    "description": "Task title (required)"
                },
                "description": {
                    "type": "string",
                    "description": "Task description (optional)"
                }
            },
            "required": ["title"]
        }
    },
    "update_task": {
        "description": "Update an existing task",
        "parameters": {
            "type": "object",
            "properties": {
                "task_id": {
                    "type": "integer",
                    "description": "Task ID to update"
                },
                "title": {
                    "type": "string",
                    "description": "New task title (optional)"
                },
                "description": {
                    "type": "string",
                    "description": "New task description (optional)"
                },
                "completed": {
                    "type": "boolean",
                    "description": "Task completion status (optional)"
                }
            },
            "required": ["task_id"]
        }
    },
    "delete_task": {
        "description": "Delete a task",
        "parameters": {
            "type": "object",
            "properties": {
                "task_id": {
                    "type": "integer",
                    "description": "Task ID to delete"
                }
            },
            "required": ["task_id"]
        }
    },
    "list_tasks": {
        "description": "List all user's tasks",
        "parameters": {
            "type": "object",
            "properties": {}
        }
    }
}
