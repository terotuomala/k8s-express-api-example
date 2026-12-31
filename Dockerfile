# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:4099ba487b3ec8001387fb2f0f59d0961c4e59b386534a231ca42d85fd1960dc as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:4099ba487b3ec8001387fb2f0f59d0961c4e59b386534a231ca42d85fd1960dc as release

# Switch to non-root user uid=65532(node)
USER node

# Set environment variables
ENV NPM_CONFIG_LOGLEVEL=warn
ENV NODE_ENV=production

# Change working directory
WORKDIR /app

# Copy app directory from build stage
COPY --link --chown=65532 --from=build /app .

EXPOSE 3001

CMD ["src/index.js"]
