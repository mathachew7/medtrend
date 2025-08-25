# Dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY nlp/ nlp/
COPY entrypoint.sh .
RUN chmod +x entrypoint.sh
ENTRYPOINT ["./entrypoint.sh"]
