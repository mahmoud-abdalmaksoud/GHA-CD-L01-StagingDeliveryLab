# Multi-stage Build-Once Dockerfile for Angular SPA (ticketflow-web)
FROM node:22-alpine AS build
WORKDIR /app

COPY src/ticketflow-web/package.json ./
RUN npm install --no-audit --no-fund

COPY src/ticketflow-web/ ./
RUN npm run build

FROM nginx:1.27-alpine AS runtime
# Copy container-level Nginx config (serves SPA + disables cache on /assets/config.json)
COPY src/ticketflow-web/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/ticketflow-web/browser /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
