FROM node:22-alpine
LABEL org.opencontainers.image.source="https://github.com/kim40404/qa-anything"
LABEL org.opencontainers.image.license="MIT"
LABEL io.modelcontextprotocol.server.name="io.github.kim40404/qa-anything"
ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
RUN apk add --no-cache python3
WORKDIR /app
COPY . .
RUN npm ci && npm run build && npm prune --omit=dev
USER node
ENTRYPOINT ["node", "bin/qa-anything.js", "mcp"]
