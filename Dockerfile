FROM docker.io/library/node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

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
