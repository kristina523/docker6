FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    x11-apps \
    openjdk-17-jre \
    xauth \
    xorg \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY calc.jar /app/calc.jar

ENV DISPLAY=:0

CMD ["xeyes"]

