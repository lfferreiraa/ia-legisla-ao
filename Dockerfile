FROM python:3.12-slim
WORKDIR /app
COPY pyproject.toml poetry.lock* /app/
RUN pip install --no-cache-dir poetry && \
    poetry config virtualenvs.create false && \
    poetry install --no-dev -E ""
COPY . /app
ENV PYTHONUNBUFFERED=1
EXPOSE 8501 8000
CMD ["poetry", "run", "streamlit", "run", "app/main.py", "--server.port", "8501", "--server.address", "0.0.0.0"]
