FROM python:3.14.7-alpine

WORKDIR /app

COPY gumo ./gumo
COPY requirements.txt .

RUN apk add git

RUN pip install --upgrade pip
RUN pip install -r requirements.txt

ENTRYPOINT ["python", "-m", "gumo"]
