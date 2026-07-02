# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from fastapi import APIRouter

from app.modules.agriculture.schemas import GenerateRequest, GenerateResponse
from app.modules.agriculture.service import generate

router = APIRouter()


@router.post("/", response_model=GenerateResponse)
async def agriculture(payload: GenerateRequest) -> GenerateResponse:
    return await generate(payload)