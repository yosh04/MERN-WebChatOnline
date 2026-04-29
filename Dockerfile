# ---------- Stage 1: Build Frontend ----------
FROM node:22 AS frontend-build

WORKDIR /app/frontend

COPY frontend/package*.json ./
RUN npm install

COPY frontend/ ./
RUN npm run build


# ---------- Stage 2: Install Backend Dependencies ----------
FROM node:22 AS backend-build

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY backend ./backend


# ---------- Stage 3: Production Runtime ----------
FROM node:22-slim

WORKDIR /app


COPY --from=backend-build /app /app

COPY --from=frontend-build /app/frontend/dist /app/frontend/dist

ENV NODE_ENV=production

EXPOSE 3000

CMD ["npm","start"]