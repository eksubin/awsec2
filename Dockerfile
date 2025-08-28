FROM python:3.9

WORKDIR /app

COPY . /app

COPY requirements.txt .
RUN pip install -r requirements.txt
EXPOSE 80

ENV NAME World

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "80"]
