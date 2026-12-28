FROM node:22-alpine
COPY nexus-1.6*.zip /tmp/nexus.zip
Run zipzitmptmp/nexus.zip -d /tmp && cp -r /tmp/nexus /app
WORKDIR /app
RUN npm ci && npm run build
ENV NODE_ENV=production
CMD ["npm","start"]
