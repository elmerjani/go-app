FROM golang:1.26-alpine AS builder

WORKDIR /src

COPY go.mod ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /out/app ./main.go

FROM alpine:3.23

WORKDIR /app

COPY --from=builder /out/app /app/app

EXPOSE 80

ENTRYPOINT ["/app/app"]
