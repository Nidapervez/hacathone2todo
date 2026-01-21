# Phase 3 Quick Reference

## What Was Built

### T-007: Chat Interface
- User-friendly chat UI at `/chat`
- Message history with timestamps
- Send button, input field, loading states
- Links to Dashboard and Logout

### T-008: Chat API
- Endpoint: `POST /api/chat`
- Input: `{ "message": "user input" }`
- Output: `{ "response": "string", "tool": "string", "status": "success|error" }`
- Authentication: JWT (Bearer token)

### T-009: Tool Definitions
Four tools available:
1. **add_task** - Create task with title + optional description
2. **update_task** - Update title, description, or completion status
3. **delete_task** - Delete task by ID
4. **list_tasks** - List all user's tasks

### T-010: Intent Detection & Execution
Patterns recognized:
- "create/add/new task X" → add_task
- "list/show/my/all tasks" → list_tasks  
- "delete/remove/done with X" → delete_task
- "update/mark/complete/finish X" → update_task

### T-011: Security
- User can only see/modify own tasks
- Ownership verified on every operation
- JWT validation on all endpoints
- Proper error codes (401, 403, 404)

## How to Use

### As User
1. Go to Dashboard
2. Click "AI Chat" button
3. Type: "Create task to write report"
4. Response: "✅ Task created: 'write report'"
5. Type: "List my tasks"
6. Response: "📋 Your tasks (n): ..."

### As Developer
1. Check `backend/services/ai_service.py` for logic
2. Add new intent: Add pattern to `_detect_intent()`
3. Add new tool: Add method like `_tool_*` and to `_execute_tool()`
4. Update response: Modify `_format_response()`

## Code Locations

| Component | File |
|-----------|------|
| Chat UI | `frontend/app/chat/page.tsx` |
| Chat API | `backend/api/chat.py` |
| Tool Defs | `backend/tools/mcp_tools.py` |
| AI Service | `backend/services/ai_service.py` |
| Main App | `backend/main.py` |

## Known Features

✅ Task creation via chat  
✅ Task listing with completion status  
✅ Task updates (title, description, status)  
✅ Task deletion  
✅ User data isolation  
✅ Natural language understanding  
✅ Error handling  
✅ Loading states  

## Extending the System

### Add New Intent
1. Update `_detect_intent()` method
2. Add pattern to existing intent or create new one
3. Extract parameters with regex or helper methods
4. Execute tool via `_execute_tool()`

### Add New Tool
1. Define in `backend/tools/mcp_tools.py`
2. Create `_tool_*()` method in `AIService`
3. Add case in `_execute_tool()`
4. Format response in `_format_response()`

### Add New Response Type
- Modify `_format_response()` method
- Add user-friendly messaging
- Include relevant emoji indicators
- Handle edge cases (empty lists, etc)

## Testing Examples

```bash
# Terminal 1: Backend
cd backend && uvicorn main:app --reload

# Terminal 2: Frontend  
cd frontend && npm run dev

# Browser: http://localhost:3000/login
# -> Sign up
# -> Dashboard
# -> Click "AI Chat"
# -> Type: "create task for lunch"
# -> Type: "list tasks"
# -> Type: "mark task 1 done"
# -> Type: "delete task 1"
```

## Performance Notes

- Intent detection: < 100ms (regex-based)
- Tool execution: Depends on DB (usually < 500ms)
- Response generation: < 100ms
- No external AI API calls (local processing)

## Troubleshooting

**"Module not found" error**
- Ensure `frontend/lib/api.ts` exists
- Check tsconfig paths: `@/* → ./*`

**401 Unauthorized on chat**
- User not logged in - redirect to /login
- Token expired - need to login again
- Check localStorage for "token" key

**Tool execution fails**
- Check task ID exists in database
- Verify user owns the task
- Check Neon PostgreSQL connection

**Intent not detected**
- Check message matches patterns in `_detect_intent()`
- Add logging to see which pattern matched
- Extend regex patterns as needed

## Architecture Principles Applied

✅ No direct database access from chat  
✅ All operations through defined tools  
✅ User context passed to every operation  
✅ Stateless backend  
✅ JWT for authentication  
✅ Proper separation of concerns  
✅ Reusable tool definitions  
✅ Error handling at API boundary  
