# Stage 1: Builder (ติดตั้ง dependencies)
FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Stage 2: Final Image (เอาเฉพาะที่จำเป็นต้องรันจริง)
FROM python:3.12-slim
WORKDIR /app

# สร้าง User ธรรมดาที่ไม่ใช่ root เพื่อความปลอดภัย
RUN useradd -m appuser

# ก๊อปปี้ package จาก Stage 1
COPY --from=builder /root/.local /home/appuser/.local
COPY ./app ./app

# กำหนดสิทธิ์และเปลี่ยนไปใช้ appuser
ENV PATH=/home/appuser/.local/bin:$PATH
RUN chown -R appuser:appuser /app
USER appuser

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]