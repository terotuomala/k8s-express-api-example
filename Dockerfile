# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:1337e46155b1f8bed9868e4a2802c2cb64008eaff61d385364eb3f58a2e0b6a0 as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:1337e46155b1f8bed9868e4a2802c2cb64008eaff61d385364eb3f58a2e0b6a0 as release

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
