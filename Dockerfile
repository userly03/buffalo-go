FROM gobuffalo/buffalo:v0.18.14 as builder
ENV GOPROXY http://proxy.golang.org
RUN mkdir -p /src/buffalo-go
WORKDIR /src/buffalo-go
COPY go.mod go.mod
COPY go.sum go.sum
RUN go mod download
ADD . .
RUN buffalo build --static -o /bin/app

FROM alpine
RUN apk add --no-cache bash
RUN apk add --no-cache ca-certificates
WORKDIR /bin/
COPY --from=builder /bin/app .
ENV ADDR=0.0.0.0
EXPOSE 3000
CMD /bin/app migrate; /bin/app
