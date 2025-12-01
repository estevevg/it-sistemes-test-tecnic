FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    bash-completion \
    python3-dev \
    python3-venv \
    make

RUN echo ". /etc/bash_completion" >> /root/.bashrc

WORKDIR /opt/app

COPY . .

RUN make env
