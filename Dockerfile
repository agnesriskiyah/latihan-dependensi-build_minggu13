# Stage 1: Dependencies
FROM node:25-alpine AS dependencies

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev


# Stage 2: Production
FROM node:25-alpine AS production

WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules

COPY package*.json ./
COPY index.js .

EXPOSE 3000

CMD ["npm", "start"]