# Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
# 
# Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
import torchvision # Pre-import to resolve dynamic linking conflict with TensorFlow
import uvicorn

from src.core.config import settings
from src.main import create_app

app = create_app()

if __name__ == "__main__":
    uvicorn.run("run:app", host=settings.HOST, port=settings.PORT, reload=settings.DEBUG)
