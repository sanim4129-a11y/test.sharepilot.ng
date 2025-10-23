# --------------------------------------------------------------
# Dockerfile — VideoAssemblyTool (MoviePy + gTTS + PIL)
# High-quality video generation environment
# --------------------------------------------------------------

# ✅ Use lightweight Python image with FFmpeg preinstalled
FROM python:3.11-slim

# --------------------------------------------------------------
# 🛠 System Dependencies
# --------------------------------------------------------------
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    libsm6 \
    libxext6 \
    libfontconfig1 \
    ttf-dejavu \
    && rm -rf /var/lib/apt/lists/*

# --------------------------------------------------------------
# 📂 App Directory Setup
# --------------------------------------------------------------
WORKDIR /app

# Copy dependencies first (for efficient caching)
COPY requirements.txt .

# --------------------------------------------------------------
# 📦 Python Dependencies
# --------------------------------------------------------------
RUN pip install --upgrade pip && \
    pip install -r requirements.txt

# --------------------------------------------------------------
# 🧩 Copy Application Files
# --------------------------------------------------------------
COPY . .

# --------------------------------------------------------------
# 🧪 Default Command
# You can override this to run specific test or generation scripts
# Example: docker run -v $(pwd):/app myvideo python test_video_assembly.py
# --------------------------------------------------------------
CMD ["python", "generate_test_assets.py"]
