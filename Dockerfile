FROM python:3.11-alpine

RUN apk add --no-cache curl

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8080

ENV URL_PREFIX=""
ENV URL_SCHEME="http"

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8080/${URL_PREFIX:+${URL_PREFIX#/}/}health || exit 1

CMD sh -c "waitress-serve --port=8080 --threads=8 --connection-limit=500 --channel-timeout=120 ${URL_PREFIX:+--url-prefix=$URL_PREFIX} ${URL_SCHEME:+--url-scheme=$URL_SCHEME} --call app:create_app"
