FROM docker.io/library/node:26-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3

WORKDIR /app

COPY ./src/ ./

RUN npm set progress=false && \
    npm config set depth 0 && \
    npm install --omit=dev && \
    npm audit fix

ENV URL=""
ENV CSS_SELECTOR=""
ENV PROMETHEUS_METRIC_NAME=""

EXPOSE 3000

CMD [ "npm", "start" ]
