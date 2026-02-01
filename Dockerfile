FROM alpine:3.19

RUN apk add --no-cache netcat-openbsd

COPY app.sh /app.sh

RUN chmod +x /app.sh

CMD ["/app.sh"]