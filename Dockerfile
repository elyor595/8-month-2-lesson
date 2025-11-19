from node:alpine AS BUILER

WORKDIR / app

COPY /*.jso / app/

RUN npm install

COPY . .

Run npm run build

FROM node:alpine
WORKDIR /app
COPY --from=BUIDLER /app .

EXPOSE 3000
CMD [ "npm", "run", "start:prod" ]