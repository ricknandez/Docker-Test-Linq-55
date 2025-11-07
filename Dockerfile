
# syntax=docker/dockerfile:1
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
# Ejecuta linting de HTML y CSS al arrancar el contenedor
CMD sh -c "npx htmlhint 'src/**/*.html' && npx stylelint 'src/**/*.css'"
