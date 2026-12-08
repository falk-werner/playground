FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt update \
    && apt install --yes --no-install-recommends \
        build-essential \
        pkg-config \
        cmake \
        curl \
        ca-certificates \
        git \
        openssh-client \
        gnupg2 \
        libgtest-dev libgmock-dev \
        libcurl4-openssl-dev libatomic-ops-dev \
        libpng-dev \
        libssl-dev \
        libglib2.0-dev libglib2.0-dev-bin dbus \
        ncurses-dev \
        libarchive-dev        
