FROM nvidia/cuda:12.8.0-devel-ubuntu22.04

ENV NVIDIA_VISIBLE_DEVICES=all
ENV NVIDIA_DRIVER_CAPABILITIES=compute,utility
ENV PATH=/usr/local/nvidia/bin:${PATH}
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:${LD_LIBRARY_PATH}

RUN apt-get update && apt-get install -y --no-install-recommends \
    ocl-icd-libopencl1 \
    clinfo \
    pkg-config \
    wget \
    make \
    build-essential \
    git \
    libcurl4-openssl-dev \
    libssl-dev \
    zlib1g-dev \
    pciutils \
    python3 \
    python3-pip \
    p7zip-full \
    p7zip-rar \
    && rm -rf /var/lib/apt/lists/* \
    && update-pciids \
    && mkdir -p /etc/OpenCL/vendors \
    && echo "libnvidia-opencl.so.1" > /etc/OpenCL/vendors/nvidia.icd \
    && mkdir -p /etc/ld.so.conf.d \
    && echo "/usr/local/nvidia/lib" >> /etc/ld.so.conf.d/nvidia.conf \
    && echo "/usr/local/nvidia/lib64" >> /etc/ld.so.conf.d/nvidia.conf

# OpenSSH 10.6p2 client only (ML-KEM post-quantum key exchange), installed under /usr/local so
# apt-installed openssh-server (e.g. vast.ai) does not conflict; autoconf is removed after the build
ARG OPENSSH_REF=d449e662b6b8b8cb20e852d8084c269af1c5e8f1

RUN apt-get update && apt-get install -y --no-install-recommends autoconf \
    && git clone https://github.com/openssh/openssh-portable.git /tmp/openssh \
    && cd /tmp/openssh \
    && git checkout "${OPENSSH_REF}" \
    && autoconf && autoheader \
    && ./configure --prefix=/usr/local --sysconfdir=/usr/local/etc/ssh \
    && make -j"$(nproc)" \
    && make install-nokeys DESTDIR=/tmp/openssh-stage \
    && cd /tmp/openssh-stage \
    && install -d /usr/local/bin /usr/local/libexec /usr/local/etc/ssh \
    && install -m 0755 usr/local/bin/ssh usr/local/bin/scp usr/local/bin/sftp usr/local/bin/ssh-add \
        usr/local/bin/ssh-agent usr/local/bin/ssh-keygen usr/local/bin/ssh-keyscan /usr/local/bin/ \
    && install -m 0755 usr/local/libexec/ssh-pkcs11-helper usr/local/libexec/ssh-sk-helper /usr/local/libexec/ \
    && install -m 0644 usr/local/etc/ssh/ssh_config /usr/local/etc/ssh/ssh_config \
    && cd / \
    && rm -rf /tmp/openssh /tmp/openssh-stage \
    && apt-get purge -y --auto-remove autoconf \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root

# hashcat v8.1.0
ARG HASHCAT_REF=b09d6f32499d820a69fbf52c762e3f941dc19d2b

RUN git clone https://github.com/hashcat/hashcat.git \
    && cd hashcat \
    && git checkout "${HASHCAT_REF}" \
    && make -j"$(nproc)"

WORKDIR /root/hashcat
