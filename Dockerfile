FROM node:22-alpine

WORKDIR /app
ENV NODE_ENV=production

RUN apk add --no-cache unzip
COPY realm-awakens-source.zip /tmp/realm-awakens-source.zip
RUN unzip -q /tmp/realm-awakens-source.zip -d /app \
    && rm /tmp/realm-awakens-source.zip \
    && npm ci \
    && npm run build

EXPOSE 10000
CMD ["npm", "start"]
