FROM node:20-alpine AS build

WORKDIR /app

# Cache dependencies layer by copying manifests first.
COPY package.json package-lock.json ./
RUN npm ci

# Copy sources and build static files.
COPY . .
RUN npm run build

FROM nginx:1.27-alpine AS runtime

# Copy only build artifacts into the runtime image.
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
