FROM gcc:latest

WORKDIR /app

RUN mkdir -p /app/dados

COPY sce_v1.c .
COPY sqlite3.c .
COPY sqlite3.h .

RUN gcc sce_v1.c sqlite3.c -o sce_v1

CMD ["./sce_v1"]

