FROM golang:1-alpine AS build
WORKDIR /src
COPY server.go .
COPY site/ site/
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /landing server.go

FROM scratch
COPY --from=build /landing /landing
USER 65532:65532
EXPOSE 3000
ENTRYPOINT ["/landing"]
