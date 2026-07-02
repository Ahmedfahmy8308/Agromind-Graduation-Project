# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

from dataclasses import dataclass
from functools import lru_cache
import logging
import json
from threading import Lock
from urllib import error, request

from app.schemas import ResponseMode

from app.core.config import settings


logger = logging.getLogger(__name__)


@dataclass(frozen=True)
class ChatTurn:
    role: str
    content: str


class OllamaGenerator:
    def __init__(self) -> None:
        self.base_url = settings.OLLAMA_BASE_URL.rstrip("/")
        self.model_name = settings.OLLAMA_MODEL
        self.timeout_s = settings.OLLAMA_TIMEOUT_S
        self._ready = False
        self._lock = Lock()

    def load(self) -> None:
        if self._ready:
            return

        with self._lock:
            if self._ready:
                return

            health_url = f"{self.base_url}/api/tags"
            req = request.Request(health_url, method="GET")
            try:
                with request.urlopen(req, timeout=self.timeout_s):
                    self._ready = True
            except error.URLError as exc:
                raise RuntimeError(
                    f"Cannot reach Ollama at {self.base_url}. Start Ollama and ensure model '{self.model_name}' is available."
                ) from exc

    def generate(
        self,
        system_prompt: str,
        messages: list[ChatTurn],
        max_new_tokens: int,
        temperature: float,
        top_p: float,
        response_mode: ResponseMode = "balanced",
    ) -> str:
        self.load()

        trimmed_messages = self._trim_messages(messages)
        mode_profile = self._mode_profile(response_mode)

        api_messages = [{"role": "system", "content": system_prompt}]
        api_messages.extend({"role": turn.role, "content": turn.content} for turn in trimmed_messages)

        safe_num_predict = int(max(16, min(max_new_tokens, mode_profile["num_predict"])))
        safe_temperature = float(max(0.0, min(temperature, mode_profile["temperature_cap"])))
        safe_top_p = float(max(0.1, min(top_p, mode_profile["top_p_cap"])))

        payload = {
            "model": self.model_name,
            "messages": api_messages,
            "stream": False,
            "keep_alive": settings.OLLAMA_KEEP_ALIVE,
            "options": {
                "num_predict": safe_num_predict,
                "temperature": safe_temperature,
                "top_p": safe_top_p,
                "top_k": int(mode_profile["top_k"]),
                "repeat_penalty": float(mode_profile["repeat_penalty"]),
                "num_ctx": int(mode_profile["num_ctx"]),
                "num_thread": int(settings.OLLAMA_NUM_THREAD),
            },
        }

        body = json.dumps(payload).encode("utf-8")
        req = request.Request(
            f"{self.base_url}/api/chat",
            data=body,
            headers={"Content-Type": "application/json"},
            method="POST",
        )

        try:
            with request.urlopen(req, timeout=self.timeout_s) as resp:
                data = json.loads(resp.read().decode("utf-8"))
        except error.HTTPError as exc:
            details = exc.read().decode("utf-8", errors="ignore")
            raise RuntimeError(f"Ollama HTTP error {exc.code}: {details}") from exc
        except error.URLError as exc:
            raise RuntimeError(f"Cannot connect to Ollama at {self.base_url}") from exc

        text = (data.get("message") or {}).get("content", "")
        text = self._normalize_output(text)
        if self._needs_markdown_repair(text):
            text = self._repair_markdown(text, system_prompt, trimmed_messages, safe_num_predict)
        text = self._ensure_markdown(text)
        return text or "لم يتمكن النموذج من إنتاج رد مناسب لهذه الرسالة."

    @staticmethod
    def _mode_profile(response_mode: ResponseMode) -> dict[str, float | int]:
        if response_mode == "fast":
            return {
                "num_predict": min(160, settings.OLLAMA_MAX_NEW_TOKENS),
                "temperature": 0.15,
                "temperature_cap": 0.25,
                "top_p_cap": 0.9,
                "top_k": 16,
                "repeat_penalty": 1.10,
                "num_ctx": min(1024, settings.OLLAMA_NUM_CTX),
            }

        if response_mode == "deep":
            return {
                "num_predict": min(240, settings.OLLAMA_MAX_NEW_TOKENS),
                "temperature": 0.20,
                "temperature_cap": 0.35,
                "top_p_cap": 0.95,
                "top_k": 32,
                "repeat_penalty": 1.12,
                "num_ctx": settings.OLLAMA_NUM_CTX,
            }

        return {
            "num_predict": min(220, settings.OLLAMA_MAX_NEW_TOKENS),
            "temperature": 0.18,
            "temperature_cap": 0.30,
            "top_p_cap": 0.92,
            "top_k": 20,
            "repeat_penalty": 1.11,
            "num_ctx": settings.OLLAMA_NUM_CTX,
        }

    @staticmethod
    def _trim_messages(messages: list[ChatTurn]) -> list[ChatTurn]:
        clipped = messages[-settings.MAX_HISTORY_TURNS :]
        out: list[ChatTurn] = []
        for turn in clipped:
            content = (turn.content or "").strip()
            if not content:
                continue
            if len(content) > settings.MAX_MESSAGE_CHARS:
                content = content[-settings.MAX_MESSAGE_CHARS :]
            out.append(ChatTurn(role=turn.role, content=content))
        return out

    @staticmethod
    def _normalize_output(text: str) -> str:
        import re
        cleaned = text.replace("\u200f", "").replace("\u200e", "").replace("\ufeff", "")
        cleaned = re.sub(r'🐉\s*', '', cleaned)
        cleaned = re.sub(r'[\u4e00-\u9fff]+', '', cleaned)
        cleaned = cleaned.replace("\r\n", "\n").replace("\r", "\n")
        cleaned = re.sub(r'\n{3,}', '\n\n', cleaned)
        cleaned = cleaned.strip()
        if not cleaned:
            return ""
        return cleaned

    @staticmethod
    def _needs_markdown_repair(text: str) -> bool:
        if not text:
            return True
        has_markdown = text.lstrip().startswith("#") or "**" in text or any(
            line.lstrip().startswith(("-", "*", "1.")) for line in text.splitlines()
        )
        has_cjk = any("\u4e00" <= ch <= "\u9fff" for ch in text)
        return has_cjk or not has_markdown

    @staticmethod
    def _ensure_markdown(text: str) -> str:
        if not text:
            return text
        stripped = text.lstrip()
        if stripped.startswith("#") or "**" in text or any(
            line.lstrip().startswith(("-", "*", "1.")) for line in text.splitlines()
        ):
            return text

        lines = [line.strip() for line in text.splitlines() if line.strip()]
        if not lines:
            return text

        body = "\n".join(f"- {line}" for line in lines[:5])
        return f"## الخلاصة\n{body}"

    def _repair_markdown(
        self,
        text: str,
        system_prompt: str,
        messages: list[ChatTurn],
        safe_num_predict: int,
    ) -> str:
        repair_prompt = (
            f"{system_prompt}\n\n"
            "## Post-processing request\n"
            "أعد صياغة النص التالي إلى Markdown عربي فقط، بدون صيني أو أي سكريبت دخيل، وحافظ على المعنى.\n\n"
            f"## النص\n{text}"
        )
        repair_messages = [{"role": "system", "content": repair_prompt}]
        repair_messages.extend({"role": turn.role, "content": turn.content} for turn in messages[-2:])

        payload = {
            "model": self.model_name,
            "messages": repair_messages,
            "stream": False,
            "keep_alive": settings.OLLAMA_KEEP_ALIVE,
            "options": {
                "num_predict": min(120, safe_num_predict),
                "temperature": 0.0,
                "top_p": 1.0,
                "top_k": 20,
                "repeat_penalty": float(settings.OLLAMA_REPEAT_PENALTY),
                "num_ctx": int(settings.OLLAMA_NUM_CTX),
                "num_thread": int(settings.OLLAMA_NUM_THREAD),
            },
        }

        body = json.dumps(payload).encode("utf-8")
        req = request.Request(
            f"{self.base_url}/api/chat",
            data=body,
            headers={"Content-Type": "application/json"},
            method="POST",
        )
        try:
            with request.urlopen(req, timeout=self.timeout_s) as resp:
                data = json.loads(resp.read().decode("utf-8"))
        except Exception:
            return text

        repaired = (data.get("message") or {}).get("content", "")
        repaired = self._normalize_output(repaired)
        return repaired or text


class GeminiGenerator:
    def __init__(self) -> None:
        self.api_key = settings.GEMINI_API_KEY
        self.model_name = settings.GEMINI_MODEL
        self.timeout_s = 60

    def generate(
        self,
        system_prompt: str,
        messages: list[ChatTurn],
        max_new_tokens: int,
        temperature: float,
        top_p: float,
        response_mode: ResponseMode = "balanced",
    ) -> str:
        if not self.api_key:
            raise RuntimeError("Gemini API key is not set. Please add GEMINI_API_KEY to your .env file.")

        trimmed_messages = self._trim_messages(messages)

        # Map role 'assistant' -> 'model' for Gemini
        gemini_contents = []
        for turn in trimmed_messages:
            role = "model" if turn.role == "assistant" else "user"
            gemini_contents.append({
                "role": role,
                "parts": [{"text": turn.content}]
            })

        # Determine max tokens and thinking configuration based on response_mode.
        # Since Gemini's reasoning/thinking tokens count toward the output limit,
        # and domain responses can be long, we set high limits to prevent truncation.
        if response_mode == "deep":
            # Enable reasoning and set a high token limit to allow for thoughts + output
            max_tokens_limit = 4096
            thinking_config = None
        else:
            # For fast/balanced, disable thinking to get instant responses and avoid token overhead
            max_tokens_limit = max(2048, max_new_tokens)
            thinking_config = {"thinkingBudget": 0}

        generation_config = {
            "temperature": float(temperature),
            "topP": float(top_p),
            "maxOutputTokens": max_tokens_limit
        }
        if thinking_config is not None:
            generation_config["thinkingConfig"] = thinking_config

        models_to_try = [self.model_name]
        for fallback in ["gemini-2.5-flash", "gemini-2.0-flash", "gemini-3.1-flash-lite", "gemini-flash-latest"]:
            if fallback != self.model_name:
                models_to_try.append(fallback)

        last_exc = None
        data = None

        for model in models_to_try:
            # Build configuration specifically for this model
            model_gen_config = generation_config.copy()
            # Only keep thinkingConfig for models that support it (exclude 1.5, latest, and lite variants)
            if "thinkingConfig" in model_gen_config:
                if any(x in model for x in ["1.5", "latest", "lite"]):
                    del model_gen_config["thinkingConfig"]

            payload = {
                "contents": gemini_contents,
                "systemInstruction": {
                    "parts": [{"text": system_prompt}]
                },
                "generationConfig": model_gen_config
            }

            body = json.dumps(payload).encode("utf-8")
            api_url = f"https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent?key={self.api_key}"
            req = request.Request(
                api_url,
                data=body,
                headers={"Content-Type": "application/json"},
                method="POST",
            )
            try:
                with request.urlopen(req, timeout=self.timeout_s) as resp:
                    data = json.loads(resp.read().decode("utf-8"))
                break  # Success, exit fallback loop
            except error.HTTPError as exc:
                details = exc.read().decode("utf-8", errors="ignore")
                last_exc = RuntimeError(f"Gemini HTTP error {exc.code} for model {model}: {details}")
                logger.warning(f"Failed to generate using model {model}, trying fallback. Error: {last_exc}")
            except error.URLError as exc:
                last_exc = RuntimeError(f"Cannot connect to Gemini API for model {model}")
                logger.warning(f"Failed to generate using model {model}, trying fallback. Error: {last_exc}")

        if data is None:
            if last_exc:
                raise last_exc
            raise RuntimeError("Gemini generation failed on all models.")

        try:
            candidates = data.get("candidates", [])
            if not candidates:
                return "لم يتمكن نموذج Gemini من إنتاج رد مناسب لهذه الرسالة."
            
            parts = candidates[0].get("content", {}).get("parts", [])
            if not parts:
                return "لم يتمكن نموذج Gemini من إنتاج رد مناسب لهذه الرسالة."
            
            text = parts[0].get("text", "")
            return text
        except Exception as exc:
            raise RuntimeError(f"Failed to parse Gemini API response: {str(exc)}") from exc

    @staticmethod
    def _trim_messages(messages: list[ChatTurn]) -> list[ChatTurn]:
        clipped = messages[-settings.MAX_HISTORY_TURNS :]
        out: list[ChatTurn] = []
        for turn in clipped:
            content = (turn.content or "").strip()
            if not content:
                continue
            if len(content) > settings.MAX_MESSAGE_CHARS:
                content = content[-settings.MAX_MESSAGE_CHARS :]
            out.append(ChatTurn(role=turn.role, content=content))
        return out


@lru_cache(maxsize=1)
def get_generator() -> OllamaGenerator | GeminiGenerator:
    if settings.LLM_PROVIDER.lower() == "gemini":
        return GeminiGenerator()
    return OllamaGenerator()