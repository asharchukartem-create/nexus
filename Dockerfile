FROM node:22-alpine
COPY ["nexus-1.5 (1).zip", "/tmp/nexus.zip"]
RUN unzip /tmp/nexus.zip -d /tmp && cp -r /tmp/nexus /app
WORKDIR /app
RUN npm ci && npm run build
ENV NODE_ENV=production
CMD ["npm","start"]
