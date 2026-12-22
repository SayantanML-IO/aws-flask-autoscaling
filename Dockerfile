FROM python:3.12-slim
WORKDIR /app
RUN pip install flask==3.1.3
COPY app.py .
CMD ["python", "app.py"]

