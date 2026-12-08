
FROM python:3.12-alpine

LABEL description="央视频全频道直播代理（Python 主网关 + Node.js 伴生引擎）"

ENV TZ=Asia/Shanghai \
    PYTHONUNBUFFERED=1 \
    YSP_DATA_DIR=/app/data \
    YSP_ENGINE_PORT=18788 \
    HOST=127.0.0.1

RUN apk add --no-cache \
        nodejs \
        tzdata \
        ca-certificates \
    && cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && mkdir -p /app/data

WORKDIR /app

COPY ysp-live.py ysp-engine.js ./

VOLUME ["/app/data"]

EXPOSE 8768

CMD ["python3", "-u", "ysp-live.py", "8768", "--bind", "0.0.0.0", "--engine-port", "18788", "--data-dir", "/app/data"]
