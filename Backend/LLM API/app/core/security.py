# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

from fastapi import Request
from fastapi.responses import JSONResponse
from starlette.middleware.base import BaseHTTPMiddleware

from app.core.config import settings


class ApiKeyMiddleware(BaseHTTPMiddleware):
    async def dispatch(self, request: Request, call_next):
        public_paths = {"/docs", "/redoc", "/openapi.json", "/health"}
        path = request.url.path
        root_path = request.scope.get("root_path", "")
        if root_path and path.startswith(root_path):
            path = path[len(root_path):]

        if path in public_paths:
            return await call_next(request)

        incoming_key = request.headers.get("x-api-key")
        if not incoming_key or incoming_key != settings.LLM_API_KEY:
            return JSONResponse(
                status_code=401,
                content={"detail": "Invalid or missing API key."},
            )

        return await call_next(request)