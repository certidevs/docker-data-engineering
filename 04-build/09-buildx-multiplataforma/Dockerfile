FROM --platform=$BUILDPLATFORM golang:1.27-alpine AS build
ARG TARGETOS
ARG TARGETARCH
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /out/saludo .

FROM gcr.io/distroless/static-debian13:nonroot
COPY --from=build /out/saludo /saludo
ENTRYPOINT ["/saludo"]
