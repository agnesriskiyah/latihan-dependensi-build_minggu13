FROM node:26-alpine

WORKDIR /app

COPY package*.json ./
COPY libx ./libx

RUN npm install

COPY index.js .

CMD ["npm", "start"]