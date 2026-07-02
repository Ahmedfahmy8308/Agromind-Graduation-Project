# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
from __future__ import annotations

import threading
import webbrowser

import uvicorn

from app.core.config import settings
from app.main import app


def _open_docs_page() -> None:
    browser_host = "localhost" if settings.HOST == "0.0.0.0" else settings.HOST
    webbrowser.open_new_tab(f"http://{browser_host}:{settings.PORT}/docs")


if __name__ == "__main__":
    threading.Timer(2.0, _open_docs_page).start()
    uvicorn.run("run:app", host=settings.HOST, port=settings.PORT, reload=settings.RELOAD)