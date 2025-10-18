FROM node:16-alpine

WORKDIR /app

COPY kmnr/package.json kmnr/yarn.lock ./

RUN yarn install

COPY kmnr .

EXPOSE 8080
EXPOSE 3000

CMD ["yarn", "serve"]