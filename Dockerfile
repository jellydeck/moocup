# docker build -t moocup .                      -> self-contained (builds the site inside Docker)
# docker build --target prebuilt -t moocup .    -> CI path (needs a local build/ from `pnpm build`)

FROM node:22-alpine AS build
WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN corepack enable && corepack install && pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

FROM nginx:stable-alpine AS base
RUN rm -rf /usr/share/nginx/html/*
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

# for github action, copy the already-built site
FROM base AS prebuilt
COPY build /usr/share/nginx/html

# default for plain `docker build .`
FROM base AS full
COPY --from=build /app/build /usr/share/nginx/html
