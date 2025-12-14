FROM python:3.10.19-slim-trixie

COPY requirements.txt  requirements.txt
RUN pip install -r requirements.txt
COPY app/ app/
CMD ["uvicorn","app.server:app","--host","0.0.0.0"]