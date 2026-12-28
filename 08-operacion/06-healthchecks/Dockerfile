FROM nginx:stable-alpine
HEALTHCHECK --interval=5s --timeout=3s --retries=3 CMD wget --spider http://127.0.0.1/ || exit 1
