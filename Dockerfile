# syntax=docker/dockerfile:1

# Build the Tailwind CSS and assemble the static site.
# The build stage runs on the builder's own platform: its output is plain
# files, so a multi-arch image needs no emulation.
FROM --platform=$BUILDPLATFORM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# Serve the static output with nginx.
FROM nginx:1.27-alpine AS runner
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/index.html /usr/share/nginx/html/index.html
COPY --from=build /app/privacy /usr/share/nginx/html/privacy
COPY --from=build /app/support /usr/share/nginx/html/support
COPY --from=build /app/screenshots /usr/share/nginx/html/screenshots
COPY --from=build /app/dist /usr/share/nginx/html/dist
EXPOSE 80
