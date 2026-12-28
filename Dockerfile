FROM node:22-alpine
COPY nexus.zip /tmp/
RUN unzip /tmp/nexus.zip -d /tmp && cp -r /tmp/nexus /app
WORKDIR /app
RUN npm ci && npm run build
ENV NODE_ENV=production
CMD ["npm","start"]
