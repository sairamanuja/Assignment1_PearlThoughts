FROM node:20-alpine

RUN apk add --no-cache build-base gcc autoconf automake libtool pkgconfig python3

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 1337

CMD ["npm", "run", "develop"]
