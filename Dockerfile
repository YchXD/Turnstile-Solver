FROM python:3.13-bookworm

WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Install Chromium + all required OS shared libraries (libnspr4, libnss3, libgbm, etc.)
RUN python -m patchright install --with-deps chromium

# Copy your solver files
COPY . .

# Render injects PORT (defaults to 10000)
ENV PORT=10000
EXPOSE 10000

CMD ["python", "api_solver.py"]
