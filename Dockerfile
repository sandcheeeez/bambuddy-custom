# The official image with its web interface, and the patched server files, replaced.
ARG UPSTREAM
FROM ${UPSTREAM}
COPY static/ /app/static/
COPY backend/ /app/backend/
