FROM python:3.10-slim

RUN apt-get update >/dev/null && \
    apt-get upgrade -y >/dev/null && \
    apt-get install -y --no-install-recommends \
        curl \
        git \
        advancecomp \
        optipng \
        imagemagick \
        libimage-exiftool-perl && \
    case "$(dpkg --print-architecture)" in \
        amd64) oxipng_sha256=ee09a23e500568a98ebf89b1f6f1b05acd6675daf6d0ddc35b137feb7ecd60b0 ;; \
        arm64) oxipng_sha256=e4390c589aecf435f06b30e2564e40609d5f3b9102c9f0c40dd3c09bb22d3932 ;; \
        *) echo "Unsupported architecture for oxipng" >&2; exit 1 ;; \
    esac && \
    curl -fsSL \
        https://github.com/oxipng/oxipng/releases/download/v9.1.5/oxipng_9.1.5-1_$(dpkg --print-architecture).deb \
        -o /tmp/oxipng.deb && \
    echo "$oxipng_sha256  /tmp/oxipng.deb" | sha256sum -c - && \
    apt-get install -y --no-install-recommends /tmp/oxipng.deb && \
    rm -f /tmp/oxipng.deb && \
    rm -rf /var/lib/apt/lists/*

RUN pip install pillow~=9.0

COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
