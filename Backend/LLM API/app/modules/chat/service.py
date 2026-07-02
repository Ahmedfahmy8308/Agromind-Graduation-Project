# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

import time

from fastapi import HTTPException
from starlette.concurrency import run_in_threadpool

from app.core.config import settings
from app.core.model import ChatTurn, get_generator
from app.modules.chat.model import (
    CHAT_SESSION_PROMPTS,
    ENDPOINT_NAME,
    SYSTEM_PROMPT,
    TOPIC_TO_CHAT_SESSION,
)
from app.modules.chat.schemas import GenerateRequest, GenerateResponse
from app.schemas import ChatSession


def _normalize_messages(payload: GenerateRequest) -> list[ChatTurn]:
    if payload.messages:
        turns = [ChatTurn(role=item.role, content=item.content) for item in payload.messages]
    else:
        turns = []

    filtered_turns = [turn for turn in turns if turn.role in {'user', 'assistant'}]
    if not filtered_turns:
        if payload.message and payload.message.strip():
            return [ChatTurn(role='user', content=payload.message)]
        raise HTTPException(status_code=422, detail='Conversation must contain at least one user message.')
    return filtered_turns


def _resolve_chat_system_and_session(payload: GenerateRequest) -> tuple[str, ChatSession | None]:
    if payload.chat_session:
        return CHAT_SESSION_PROMPTS[payload.chat_session], payload.chat_session

    if payload.topic and payload.topic.strip():
        topic_key = payload.topic.strip().lower()
        session = TOPIC_TO_CHAT_SESSION.get(topic_key)
        if session:
            return CHAT_SESSION_PROMPTS[session], session
        system_prompt = (
            f"{SYSTEM_PROMPT}\n\n"
            f"## Conversation Topic\n"
            f"- Topic: {payload.topic.strip()}\n"
            f"- Use this topic to stay focused, preserve thread intent, and keep the answer relevant."
        )
        return system_prompt, None

    return SYSTEM_PROMPT, 'general'


async def generate(payload: GenerateRequest) -> GenerateResponse:
    generator = get_generator()
    turns = _normalize_messages(payload)
    system_prompt, chat_session = _resolve_chat_system_and_session(payload)

    if payload.system_prompt:
        system_prompt = payload.system_prompt

    if payload.user_name and payload.user_name.strip():
        name_parts = payload.user_name.strip().split()
        first_name = name_parts[0] if name_parts else payload.user_name.strip()
        personalization = (
            f"\n\n### التوجيه الشخصي (هام جداً):\n"
            f"- اسم المستخدم الحالي هو: \"{payload.user_name.strip()}\" واسمه الأول هو \"{first_name}\".\n"
            f"- إذا كان الاسم الأول مكتوباً باللغة الإنجليزية (مثل: Ahmed أو Mohamed)، يجب عليك أنت (الـ LLM) تعريبه وكتابته بنطقه العربي الصحيح (مثل: \"أحمد\" أو \"محمد\") وناداته بالاسم المعرب، ويُحظر تماماً كتابة الاسم باللغة الإنجليزية وسط الرد العربي.\n"
            f"- ناديه باسمه الأول المعرّب بطريقة ودية وطبيعية فقط عند التحية والترحيب به لأول مرة في المحادثة.\n"
            f"- **قاعدة هامة جداً**: يُمنع تكرار مناداة المستخدم باسمه في كل رسالة أو في كل فقرة. ناديه باسمه فقط عند الترحيب به لأول مرة أو عند تقديم توجيه هام للغاية، وتحدث معه بشكل طبيعي ومباشر دون ذكر اسمه في بقية الرد."
        )
        system_prompt = f"{system_prompt}{personalization}"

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

    prompt_type = f'{ENDPOINT_NAME}/{chat_session}' if chat_session else ENDPOINT_NAME

    return GenerateResponse(
        endpoint=f'/api/{ENDPOINT_NAME}',
        prompt_type=prompt_type,
        response=response_text,
        input_messages=len(turns),
        model_path=generator.model_name,
        duration_ms=round(duration_ms, 3),
        source_module='chat',
        ml_operation=None,
        input_basis=payload.input_basis,
        chat_session=chat_session,
    )
