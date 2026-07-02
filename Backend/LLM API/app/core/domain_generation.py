# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

import time

from fastapi import HTTPException
from starlette.concurrency import run_in_threadpool

from app.core.config import settings
from app.core.ml_operations import augment_system_prompt
from app.core.model import ChatTurn, get_generator
from app.schemas import GenerateRequest, GenerateResponse, SourceModule


def normalize_user_assistant_messages(payload: GenerateRequest) -> list[ChatTurn]:
    if payload.messages:
        turns = [ChatTurn(role=item.role, content=item.content) for item in payload.messages]
    else:
        turns = []

    filtered_turns = [turn for turn in turns if turn.role in {"user", "assistant"}]
    if not filtered_turns:
        if payload.message and payload.message.strip():
            return [ChatTurn(role="user", content=payload.message)]
        raise HTTPException(status_code=422, detail="Conversation must contain at least one user message.")
    return filtered_turns


def _resolve_route_module(endpoint_segment: str) -> SourceModule:
    m = endpoint_segment.strip().lower()
    if m in ("agriculture", "aquaculture", "weather", "energy"):
        return m  # type: ignore[return-value]
    return "chat"


async def generate_for_domain_route(
    payload: GenerateRequest,
    *,
    endpoint_segment: str,
    default_system_prompt: str,
) -> GenerateResponse:
    generator = get_generator()
    turns = normalize_user_assistant_messages(payload)

    route_mod = _resolve_route_module(endpoint_segment)
    declared = payload.source_module.strip().lower() if payload.source_module else None
    if declared in {"agriculture", "aquaculture", "weather", "energy", "chat"}:
        source_module: SourceModule = declared  # type: ignore[assignment]
    else:
        source_module = route_mod

    ml_op = payload.ml_operation.strip() if payload.ml_operation else None
    ml_only = payload.input_basis == "ml_result_only"

    if payload.system_prompt:
        system_prompt = augment_system_prompt(
            payload.system_prompt,
            ml_op,
            ml_result_only=ml_only,
            user_name=payload.user_name,
        )
    else:
        system_prompt = augment_system_prompt(
            default_system_prompt,
            ml_op,
            ml_result_only=ml_only,
            user_name=payload.user_name,
        )

    prompt_type = f"{endpoint_segment}/{ml_op}" if ml_op else endpoint_segment

    start = time.perf_counter()
    response_text = await run_in_threadpool(
        generator.generate,
        system_prompt,
        turns,
        payload.max_new_tokens,
        payload.temperature,
        payload.top_p,
        payload.response_mode,
    )
    duration_ms = (time.perf_counter() - start) * 1000.0

    return GenerateResponse(
        endpoint=f"/api/{endpoint_segment}",
        prompt_type=prompt_type,
        response=response_text,
        input_messages=len(turns),
        model_path=settings.OLLAMA_MODEL,
        duration_ms=round(duration_ms, 3),
        source_module=source_module,
        ml_operation=ml_op,
        input_basis=payload.input_basis,
        chat_session=None,
    )
