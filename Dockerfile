FROM docker.io/library/node:26-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3

ENV NODE_ENV=production \
    URL="" \
    CSS_SELECTOR="" \
    PROMETHEUS_METRIC_NAME=""

WORKDIR /app

COPY src/package.json src/package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY src/app.js ./

USER node
EXPOSE 3000

CMD ["node", "app.js"]
