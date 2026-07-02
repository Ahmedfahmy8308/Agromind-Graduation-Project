# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

from typing import Literal

from pydantic import AliasChoices, BaseModel, ConfigDict, Field, model_validator


Role = Literal["system", "user", "assistant"]
ResponseMode = Literal["fast", "balanced", "deep"]
SourceModule = Literal["agriculture", "aquaculture", "weather", "energy", "chat"]
InputBasis = Literal["user_message", "ml_result_only"]
ChatSession = Literal["general", "agriculture", "aquaculture", "weather", "energy"]


class ChatMessage(BaseModel):
    role: Role
    content: str = Field(min_length=1)


class GenerateRequest(BaseModel):
    model_config = ConfigDict(populate_by_name=True, extra="ignore")

    message: str | None = Field(default=None, description="Single user message")
    messages: list[ChatMessage] | None = Field(
        default=None,
        description="Full conversation history, oldest to newest",
    )
    topic: str | None = Field(default=None, description="Optional conversation topic or domain label")
    chat_session: ChatSession | None = Field(
        default=None,
        validation_alias=AliasChoices("chat_session", "chatSession"),
        description="Chat only: fixed session profile (general + 4 domain sims). Overrides topic mapping when set.",
    )
    source_module: SourceModule | None = Field(
        default=None,
        validation_alias=AliasChoices("source_module", "sourceModule"),
        description="Caller module label for tracing; defaults to the HTTP route module when omitted.",
    )
    ml_operation: str | None = Field(
        default=None,
        validation_alias=AliasChoices("ml_operation", "mlOperation"),
        description="Sub-endpoint slug for one of the 18 ML models (e.g. crop-disease), used to attach a specialized system layer.",
    )
    input_basis: InputBasis = Field(
        default="user_message",
        validation_alias=AliasChoices("input_basis", "inputBasis"),
        description="user_message: normal chat grounded in user text. ml_result_only: after file/ML pipeline — ground only in model JSON in the user message.",
    )
    system_prompt: str | None = Field(
        default=None,
        validation_alias=AliasChoices("system_prompt", "systemPrompt"),
        description="Optional full system prompt to use for this chat session",
    )
    user_name: str | None = Field(
        default=None,
        validation_alias=AliasChoices("user_name", "userName"),
        description="Optional user's name to personalize recommendations.",
    )
    # Core LLMService sends 256; accept camelCase from .NET Web JSON.
    max_new_tokens: int = Field(
        default=220,
        ge=16,
        le=512,
        validation_alias=AliasChoices("max_new_tokens", "maxNewTokens"),
    )
    temperature: float = Field(default=0.2, ge=0.0, le=1.5)
    top_p: float = Field(
        default=0.9,
        ge=0.0,
        le=1.0,
        validation_alias=AliasChoices("top_p", "topP"),
    )
    response_mode: ResponseMode = Field(
        default="balanced",
        validation_alias=AliasChoices("response_mode", "responseMode"),
        description="Controls answer density and generation style",
    )

    @model_validator(mode="after")
    def validate_payload(self) -> "GenerateRequest":
        has_message = bool(self.message and self.message.strip())
        has_messages = bool(self.messages)

        if not has_message and not has_messages:
            raise ValueError("Provide message or messages.")

        return self


class GenerateResponse(BaseModel):
    endpoint: str
    prompt_type: str
    response: str
    input_messages: int
    model_path: str
    duration_ms: float = Field(default=0.0, description="Response generation time in milliseconds")
    source_module: SourceModule | None = Field(default=None, description="Module that served the request (route or client-declared).")
    ml_operation: str | None = Field(default=None, description="ML sub-endpoint slug when enhancement used a specific model.")
    input_basis: InputBasis | None = Field(default=None, description="Echo of whether the reply was grounded on user text vs ML-only.")
    chat_session: ChatSession | None = Field(default=None, description="Chat only: which session profile / sim was active.")