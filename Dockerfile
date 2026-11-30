FROM node:22-bookworm-slim
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev wrangler@4
COPY worker ./worker
COPY drizzle ./drizzle
COPY wrangler.toml ./wrangler.toml
COPY deploy/start.sh ./deploy/start.sh
RUN chmod +x ./deploy/start.sh
ENV PORT=3000
EXPOSE 3000
CMD ["./deploy/start.sh"]
