# Building on devices with ARM architecture results in errors
# So you either have to use AMD64 or download prebuild image (no image yet)
FROM --platform=linux/amd64 ubuntu:latest

RUN apt-get update && \
    apt-get install -y \
    cmake \
    g++ \
    make \
    python3 \
    autoconf \
    automake \
    git \
    python3-pip \
    python3.12-venv \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/speckdavid/symk.git /symk
WORKDIR /symk
RUN ./build.py && \
    chmod +x ./fast-downward.py

WORKDIR /app
COPY ./src ./src


RUN if [ -f src/requirements.txt ]; then \
    python3 -m venv env && \
    . env/bin/activate && \
    pip install --no-cache-dir -r src/requirements.txt; \
    fi


ENV PATH="/symk:${PATH}"
VOLUME /app/data
