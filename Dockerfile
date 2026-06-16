FROM node:20-slim
WORKDIR /app
COPY . .
RUN npm install
RUN npm run build
WORKDIR /app/build
EXPOSE 80
CMD ["node", "server.js"]
