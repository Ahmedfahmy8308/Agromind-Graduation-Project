# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    APP_NAME: str = "Agromind Qwen LLM API"
    APP_VERSION: str = "1.0.0"
    DEBUG: bool = True
    RELOAD: bool = False
    HOST: str = "0.0.0.0"
    PORT: int = 5010
    ALLOWED_ORIGINS: list[str] = [
        "http://localhost:3000",
        "http://localhost:3001",
        "http://localhost:5000",
        "http://localhost:8080",
    ]

    OLLAMA_BASE_URL: str = "http://localhost:11434"
    OLLAMA_MODEL: str = "qwen2.5:3b"
    OLLAMA_TIMEOUT_S: int = 300
    OLLAMA_KEEP_ALIVE: str = "30m"
    OLLAMA_NUM_CTX: int = 1536
    OLLAMA_NUM_THREAD: int = 8
    OLLAMA_TOP_K: int = 40
    OLLAMA_REPEAT_PENALTY: float = 1.08
    OLLAMA_MAX_NEW_TOKENS: int = 200
    MAX_HISTORY_TURNS: int = 8
    MAX_MESSAGE_CHARS: int = 4000
    LLM_API_KEY: str = "change_me_llm_api_key"

    LLM_PROVIDER: str = "ollama"  # or "gemini"
    GEMINI_API_KEY: str = ""
    GEMINI_MODEL: str = "gemini-2.5-flash"


    DEFAULT_MAX_NEW_TOKENS: int = 256
    DEFAULT_TEMPERATURE: float = 0.35
    DEFAULT_TOP_P: float = 0.9
    MAX_INPUT_TOKENS: int = 2048

    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8", extra="ignore")


settings = Settings()
