FROM golang:1.27-alpine AS base
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY . .

FROM base AS test
RUN go test -v ./...

FROM base AS build
RUN CGO_ENABLED=0 go build -o /out/saludo .

FROM gcr.io/distroless/static-debian13:nonroot
COPY --from=build /out/saludo /saludo
EXPOSE 8080
ENTRYPOINT ["/saludo"]
