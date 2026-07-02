# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter

from app.modules.weather.schemas import GenerateRequest, GenerateResponse
from app.modules.weather.service import generate

router = APIRouter()


@router.post("/", response_model=GenerateResponse)
async def weather(payload: GenerateRequest) -> GenerateResponse:
    return await generate(payload)