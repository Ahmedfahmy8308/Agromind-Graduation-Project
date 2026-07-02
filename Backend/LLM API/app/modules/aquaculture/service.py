# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

from app.core.domain_generation import generate_for_domain_route
from app.modules.aquaculture.model import ENDPOINT_NAME
from app.modules.chat.model import AQUACULTURE_PROMPT as SYSTEM_PROMPT
from app.modules.aquaculture.schemas import GenerateRequest, GenerateResponse


async def generate(payload: GenerateRequest) -> GenerateResponse:
    return await generate_for_domain_route(
        payload,
        endpoint_segment=ENDPOINT_NAME,
        default_system_prompt=SYSTEM_PROMPT,
    )
