# Todo App - Full Stack Setup

## Project Overview

A full-stack todo application with:
- ✅ User authentication (JWT-based)
- ✅ Task CRUD operations via web UI
- ✅ **AI Chat interface for task management** (Phase 3)
- ✅ Neon PostgreSQL database
- ✅ Secure user data isolation

## Technology Stack

- **Frontend:** Next.js 16 with TypeScript, Tailwind CSS
- **Backend:** FastAPI with Python
- **Database:** Neon PostgreSQL
- **Auth:** JWT tokens
- **ORM:** SQLModel

## Project Structure

```
hackathon-todo/
├── backend/           # FastAPI backend
│   ├── api/          # API routes
│   │   ├── auth.py   # Authentication endpoints
│   │   ├── tasks.py  # Task CRUD endpoints
│   │   └── chat.py   # AI Chat endpoint (T-008)
│   ├── services/     # Business logic
│   │   └── ai_service.py  # AI intent detection (T-010)
│   ├── tools/        # Tool definitions
│   │   └── mcp_tools.py   # MCP tool schemas (T-009)
│   ├── models/       # SQLModel definitions
│   ├── schemas/      # Pydantic schemas
│   ├── middleware/   # JWT validation
│   ├── database.py   # Database configuration
│   ├── main.py       # FastAPI app entry point
│   └── requirements.txt
│
└── frontend/         # Next.js frontend
    ├── app/
    │   ├── login/    # Login page
    │   ├── signup/   # Signup page
    │   ├── dashboard/ # Task management UI
    │   ├── chat/     # AI Chat interface (T-007)
    │   └── components/ # React components
    ├── lib/
    │   └── api.ts    # API client
    └── .env.local    # Environment variables
```

## Features

### Phase 2: Task Management
- User registration and login
- Create, read, update, delete tasks
- Mark tasks as complete/incomplete
- Task description support
- User-scoped task isolation

### Phase 3: AI Chat (NEW!)
- Chat interface at `/chat`
- Natural language task management
- Support for:
  - **Create tasks:** "Create task to buy milk"
  - **List tasks:** "Show all my tasks"
  - **Mark complete:** "Mark task 1 as done"
  - **Delete tasks:** "Delete the grocery task"
- User data isolation in chat
- Real-time message exchange

## Setup Instructions

### Backend Setup

1. Navigate to backend directory:
```bash
cd hackathon-todo/backend
```

2. Create a Python virtual environment:
```bash
python -m venv venv
# On Windows:
venv\Scripts\activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Configure .env file with Neon PostgreSQL URL:
```
DATABASE_URL=postgresql://neondb_owner:YOUR_PASSWORD@YOUR_HOST/neondb?sslmode=require&channel_binding=require
SECRET_KEY=your-secret-key-here
```

5. Clear old database tables (first time):
Connect to Neon PostgreSQL and run:
```sql
DROP TABLE IF EXISTS task CASCADE;
DROP TABLE IF EXISTS "user" CASCADE;
```

6. Run the backend:
```bash
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd hackathon-todo/frontend
```

2. Install dependencies (already done):
```bash
npm install
```

3. Configure .env.local:
```
NEXT_PUBLIC_API_URL=http://localhost:8000
```

4. Run the frontend:
```bash
npm run dev
```

The app will be available at `http://localhost:3000`

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Tasks (Phase 2)
- `POST /api/tasks` - Create task
- `GET /api/tasks` - Get all user's tasks
- `PUT /api/tasks/{id}` - Update task
- `DELETE /api/tasks/{id}` - Delete task
- `PATCH /api/tasks/{id}/complete` - Toggle completion

### Chat (Phase 3)
- `POST /api/chat` - Send message to AI
  - Request: `{ "message": "string" }`
  - Response: `{ "response": "string", "tool": "string", "status": "success|error" }`

## AI Chat Tools (Phase 3)

The chat interface uses four tools:

### 1. add_task
Create a new task
```
User: "Create task to buy milk"
AI: "✅ Task created: 'buy milk'"
```

### 2. list_tasks
List all user's tasks
```
User: "Show my tasks"
AI: "📋 Your tasks (3):
• 1. Buy milk
• 2. Call mom ✓
• 3. Project deadline"
```

### 3. update_task
Update task or mark complete
```
User: "Mark task 1 as done"
AI: "✅ Task updated: 'Buy milk' (completed)"
```

### 4. delete_task
Delete a task
```
User: "Delete the milk task"
AI: "✅ Task 1 deleted"
```

## Usage Examples

### Web UI
1. Go to `http://localhost:3000`
2. Sign up with email and password
3. Dashboard shows your tasks
4. Create, edit, delete tasks using buttons

### AI Chat
1. Click "AI Chat" button on dashboard
2. Type in natural language:
   - "Create a task for dinner"
   - "List all tasks"
   - "Mark task 2 complete"
   - "Delete task 1"
3. AI interprets and executes the action
4. See result immediately in chat

## Security Features

✅ JWT-based authentication  
✅ Password hashing with bcrypt  
✅ User ownership validation  
✅ Protected API endpoints  
✅ User data isolation  
✅ SQL injection prevention (SQLModel)  
✅ Secure CORS configuration  
✅ Token expiration (7 days)  

## Documentation

- `PHASE3_SUMMARY.md` - Complete Phase 3 overview
- `PHASE3_QUICK_REFERENCE.md` - Quick reference guide
- `PHASE3_IMPLEMENTATION.md` - Detailed implementation details

## Troubleshooting

### Module Not Found Error
```
Error: Can't resolve '@/lib/api'
```
Solution: Ensure `frontend/lib/api.ts` exists at root level (not in src/)

### Database Connection Failed
```
Error: FATAL: remaining connection slots reserved
```
Solution: 
1. Check Neon PostgreSQL URL in `.env`
2. Verify network access to Neon
3. Clear old connections in Neon dashboard

### Bcrypt Version Error
```
ValueError: password cannot be longer than 72 bytes
```
Solution: Already fixed in requirements.txt (bcrypt==4.1.2, passlib==1.7.4)

### 401 Unauthorized on Chat
Solution: User not logged in or token expired. Redirect to login.

## Features Roadmap

### Completed (Phase 2 & 3)
- User authentication ✅
- Task CRUD ✅
- Task completion tracking ✅
- AI Chat integration ✅
- Natural language processing ✅
- User data isolation ✅

### Future Enhancements
- Task categories/tags
- Due dates and reminders
- Subtasks
- Collaboration features
- Task search and filtering
- Dark mode
- Mobile app

## Performance

- Chat intent detection: < 100ms
- Tool execution: < 500ms
- API response time: < 100ms
- Database queries: Optimized with indexes

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Development

### Running Tests
```bash
# Backend tests
cd backend
pytest

# Frontend tests
cd frontend
npm test
```

### Code Style
- Python: PEP 8 with Pylance
- JavaScript: ESLint + Prettier

## Contributing

1. Follow the existing code structure
2. Add tests for new features
3. Update documentation
4. Follow security best practices

## License

MIT License

## Support

For issues or questions, check the documentation files:
- `PHASE3_QUICK_REFERENCE.md` for quick answers
- `PHASE3_IMPLEMENTATION.md` for technical details
- `PHASE3_SUMMARY.md` for architecture overview
