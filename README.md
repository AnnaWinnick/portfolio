# Anna Winnick

A temporary landing page with a visitor sign-in and email contact link. It runs as one unprivileged Go binary. Visitor names go to the portfolio container log.

Run locally with Go 1.22 or newer:

```sh
go run server.go
```

The default port is 3000. Deployments use the existing Traefik router and TLS volume. Removing the old PostgreSQL service leaves its named data volume on the host.
