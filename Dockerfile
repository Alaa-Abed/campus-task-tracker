FROM node:24-alpine
WORKDIR /app
COPY src/ ./src/
ENV PORT=3000
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
