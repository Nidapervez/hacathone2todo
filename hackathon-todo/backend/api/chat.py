"""Chat API endpoint for AI interaction"""
from fastapi import APIRouter, Depends, HTTPException, status
from pydantic import BaseModel
from sqlmodel import Session

from database import get_session
from middleware.jwt import get_current_user
from models.user import User
from services.ai_service import AIService

router = APIRouter(prefix="/api/chat", tags=["chat"])


class ChatRequest(BaseModel):
    message: str


class ChatResponse(BaseModel):
    response: str
    tool: str = None
    status: str


@router.post("", response_model=ChatResponse)
def chat(
    request: ChatRequest,
    session: Session = Depends(get_session),
    current_user: User = Depends(get_current_user)
):
    """
    T-008: AI Chat Endpoint
    Process user message and execute appropriate tools
    """
    if not request.message.strip():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Message cannot be empty"
        )

    # Create AI service with user context (T-010, T-011)
    ai_service = AIService(session, current_user)

    # Process message and execute tools
    result = ai_service.process_message(request.message)

    return ChatResponse(
        response=result["response"],
        tool=result.get("tool"),
        status=result.get("status", "success")
    )
