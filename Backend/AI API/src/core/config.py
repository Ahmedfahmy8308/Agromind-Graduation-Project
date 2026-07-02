# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    APP_NAME: str = "Agromind AI API"
    APP_VERSION: str = "0.1.0"
    DEBUG: bool = True
    HOST: str = "0.0.0.0"
    PORT: int = 5005
    ALLOWED_ORIGINS: list[str] = ["http://localhost:3000", "http://localhost:5000"]

    # Database (if needed for model metadata)
    DATABASE_URL: str = ""

    # Core API URL (for callbacks if needed)
    CORE_API_URL: str = "http://localhost:5000"

    # Shared secret expected from Core API via X-API-Key header
    AI_API_KEY: str = "change_me_ai_api_key"

    model_config = {"env_file": ".env", "env_file_encoding": "utf-8", "extra": "ignore"}


settings = Settings()
