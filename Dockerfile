FROM python:3.12-slim
WORKDIR /app
COPY backend/ .
RUN pip install --no-cache-dir -r requirements.txt Flask-SQLAlchemy
ENV DATABASE_URL=sqlite:////tmp/cafe.db
USER 1000
EXPOSE 5000
CMD ["python", "app.py"]
