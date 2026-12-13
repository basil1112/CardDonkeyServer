FROM node:20-alpine

WORKDIR /app

COPY package.json pnpm-lock.yaml ./
RUN corepack enable && corepack prepare pnpm@9.15.9 --activate \
    && pnpm install --prod --frozen-lockfile

COPY server ./server

ENV NODE_ENV=production
EXPOSE 3000

CMD ["npm", "start"]
