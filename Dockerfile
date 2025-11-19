# ---------- Stage 1: Build Angular app ----------
FROM node:18 AS build
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# ---------- Stage 2: Serve with Nginx ----------
FROM nginx:stable
WORKDIR /usr/share/nginx/html

RUN rm -rf ./*

# Adjust path if your Angular output folder differs
COPY --from=build /app/dist/softools/ .

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
