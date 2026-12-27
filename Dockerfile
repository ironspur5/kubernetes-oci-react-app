FROM node:24-bookworm-slim AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --ignore-scripts
COPY index.html ./
COPY src ./src
COPY public ./public
RUN npm run build && chmod -R a+rX build

FROM caddy:2-alpine
COPY --from=builder /app/build /srv
USER 65534:65534
EXPOSE 3000
CMD ["caddy", "file-server", "--root", "/srv", "--listen", ":3000"]
