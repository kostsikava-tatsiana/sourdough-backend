FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

CMD sh -c "npx prisma generate && npx prisma migrate dev --name init --skip-seed && npm run dev"
