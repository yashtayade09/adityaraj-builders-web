FROM node:20-bookworm-slim AS frontend-build
WORKDIR /app
COPY package*.json ./
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build

FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1
WORKDIR /app
COPY django_backend/requirements-production.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY django_backend/ /app/
COPY --from=frontend-build /app/dist /app/dist
ENV FRONTEND_DIST=/app/dist
ENV PORT=8000
EXPOSE 8000
RUN chmod +x /app/entrypoint.sh
CMD ["/app/entrypoint.sh"]
