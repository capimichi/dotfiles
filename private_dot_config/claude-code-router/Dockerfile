FROM node:22-alpine

# Pinned: bump deliberately after validating the new version.
ARG CCR_VERSION=3.1.6

RUN npm install -g @musistudio/claude-code-router@${CCR_VERSION} \
    && npm cache clean --force

# CCR keeps its SQLite config and data here; compose mounts a volume on /data.
ENV HOME=/data
WORKDIR /data

EXPOSE 3456 3458

# serve runs the management UI (3458) and the model gateway (3456).
# The trailing sleep keeps the container alive if serve ever daemonizes.
CMD ["sh", "-c", "ccr serve --no-open --gateway; exec sleep infinity"]
