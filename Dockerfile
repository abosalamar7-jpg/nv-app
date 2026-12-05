FROM alpine:3.19
RUN apk add --no-cache python3 >/dev/null 2>&1 || true
COPY . /ctx
COPY serve.py /serve.py
EXPOSE 8064
CMD ["python3","/serve.py"]
