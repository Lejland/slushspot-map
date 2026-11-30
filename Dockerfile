FROM node:22-bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates && rm -rf /var/lib/apt/lists/*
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
