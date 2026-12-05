FROM docker.io/library/node:26-alpine@sha256:454d0b047f8c94058fee4e5c4c05c6ff84eb61989321c334cbb6f343f295a9eb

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
