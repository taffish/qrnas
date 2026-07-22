ARG GCC_IMAGE=gcc:12.5.0-bookworm@sha256:98c8b0d34f13e8f6c74a8e88b0adf0d5611354bf029fd83e25bbcd830d5feb3a
ARG RUNTIME_IMAGE=busybox:1.37.0-musl@sha256:222ad6d973c0d198014546a65cd02c5fdedcc172123c5b4c2bf0af636550bd94

FROM ${GCC_IMAGE} AS builder

ARG QRNAS_VERSION=0.3.2
ARG QRNAS_TAG=v0.3.2
ARG QRNAS_COMMIT=2cb1e0ddcfebbe9d649356d5e1ed34cfd553dccf
ARG QRNAS_SHA256=b6b76d00d7f95eecbcebced482ae9d7e03ec8732a5b0152bb9e999038bfa08fd

RUN set -eux; \
    curl -fsSL --retry 5 --retry-delay 2 \
      -o /tmp/qrnas.tar.gz \
      "https://github.com/sunandanmukherjee/QRNAS/archive/refs/tags/${QRNAS_TAG}.tar.gz"; \
    echo "${QRNAS_SHA256}  /tmp/qrnas.tar.gz" | sha256sum -c -; \
    mkdir -p /tmp/qrnas; \
    tar -xzf /tmp/qrnas.tar.gz --strip-components=1 -C /tmp/qrnas; \
    make -C /tmp/qrnas clean; \
    make -C /tmp/qrnas parallel \
      CXXFLAGS='--std=c++03 -w -O3 -Iinclude -static -static-libgcc -static-libstdc++'; \
    test -x /tmp/qrnas/QRNA; \
    file /tmp/qrnas/QRNA | grep -F 'statically linked' >/dev/null; \
    mkdir -p \
      /opt/qrnas/bin \
      /opt/qrnas/share/doc/qrnas \
      /opt/qrnas/share/examples \
      /opt/qrnas/share/source; \
    install -m 0755 /tmp/qrnas/QRNA /opt/qrnas/bin/QRNA; \
    cp -a /tmp/qrnas/forcefield /opt/qrnas/share/forcefield; \
    install -m 0644 /tmp/qrnas/LICENSE /opt/qrnas/share/doc/qrnas/LICENSE.upstream; \
    install -m 0644 /tmp/qrnas/README.md /opt/qrnas/share/doc/qrnas/README.md; \
    install -m 0644 /tmp/qrnas/configfile.txt /opt/qrnas/share/examples/configfile.txt; \
    install -m 0644 /tmp/qrnas/restraints.txt /opt/qrnas/share/examples/restraints.txt; \
    install -m 0644 /tmp/qrnas.tar.gz \
      "/opt/qrnas/share/source/QRNAS-${QRNAS_TAG}.tar.gz"; \
    printf '%s\n' \
      'upstream=sunandanmukherjee/QRNAS' \
      "version=${QRNAS_VERSION}" \
      "tag=${QRNAS_TAG}" \
      "commit=${QRNAS_COMMIT}" \
      "source=https://github.com/sunandanmukherjee/QRNAS/archive/refs/tags/${QRNAS_TAG}.tar.gz" \
      "sha256=${QRNAS_SHA256}" \
      'build=portable static GNU C++03 parallel build with pthread support' \
      'runtime_banner=QRNAS version 0.3 (upstream binary banner)' \
      > /opt/qrnas/share/doc/qrnas/source.txt; \
    strip --strip-unneeded /opt/qrnas/bin/QRNA

FROM ${RUNTIME_IMAGE}

ARG QRNAS_VERSION=0.3.2
ARG QRNAS_COMMIT=2cb1e0ddcfebbe9d649356d5e1ed34cfd553dccf

LABEL maintainer="taffish@163.com"

COPY --from=builder /opt/qrnas /opt/qrnas
COPY docker/testdata/qrnas-smoke.conf /opt/qrnas/share/testdata/qrnas-smoke.conf
COPY docker/testdata/qrnas-smoke.sh /opt/qrnas/share/testdata/qrnas-smoke.sh

ENV QRNAS_ROOT=/opt/qrnas
ENV QRNAS_FF_DIR=/opt/qrnas/share/forcefield
ENV QRNAS_VERSION=${QRNAS_VERSION}
ENV QRNAS_COMMIT=${QRNAS_COMMIT}
ENV PATH=/opt/qrnas/bin:${PATH}

RUN set -eux; \
    chmod 0755 /opt/qrnas/share/testdata/qrnas-smoke.sh; \
    mkdir -p /usr/local/bin; \
    ln -s /opt/qrnas/bin/QRNA /usr/local/bin/QRNA; \
    /opt/qrnas/share/testdata/qrnas-smoke.sh identity; \
    /opt/qrnas/share/testdata/qrnas-smoke.sh refinement

ENV TAFFISH_ENV=TAFFISH
ENV TAFFISH_NAME=qrnas

WORKDIR /root
