FROM caddy:2-alpine
COPY . /srv
RUN rm -f /srv/Dockerfile /srv/.dockerignore /srv/README_FOR_CLAUDE.md
CMD ["sh","-c","caddy file-server --root /srv --listen :${PORT:-8080}"]
