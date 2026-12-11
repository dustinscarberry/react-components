# stage 1
FROM node:26-trixie AS builder

WORKDIR /usr/share/nginx/html

COPY --chown=nginx:nginx . /usr/share/nginx/html

RUN corepack enable && corepack prepare yarn@stable --activate && \
  yarn install --immutable && \
  yarn build-storybook

# stage 2
FROM nginx:mainline-alpine

COPY --from=builder /usr/share/nginx/html/storybook-static /usr/share/nginx/html
COPY /docker/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80