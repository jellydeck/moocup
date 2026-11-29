# Default target (self-contained): builds the site and packages it.
#   docker build -t moocup .
#
# Prebuilt target (used by CI, which already ran `pnpm build`):
#   docker build --target prebuilt -t moocup .
#
# The prebuilt target requires a local `build/` directory.

FROM node:22-alpine AS build
WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN corepack enable && corepack install
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

FROM nginx:stable-alpine AS base
RUN rm -rf /usr/share/nginx/html/*
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

# Skips the Node build and copies the existing static output.
FROM base AS prebuilt
COPY build /usr/share/nginx/html

# Final stage, so it is what plain `docker build .` produces.
FROM base AS full
COPY --from=build /app/build /usr/share/nginx/html
