# pull base image
FROM python:3.13-slim

# setup environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PIP_DISABLE_PIP_VERSION_CHECK=1

# create work directory
WORKDIR /code

# copy requirements and install dependencies
COPY requirements.txt .
RUN pip install -r requirements.txt

# copy project files
COPY . .