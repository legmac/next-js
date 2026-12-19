FROM reg.anykey.ltd/nx/img/node:24.10.0
WORKDIR /app
COPY package*.json .
RUN npm install
COPY . .
RUN npm run build
EXPOSE 3000
CMD [ "npm","run", "start" ]
