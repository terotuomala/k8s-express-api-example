# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:a449e368255849f02b2c526bfdcbd3c144696e580f3ca2cdc77d43766f9d7db2 as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:a449e368255849f02b2c526bfdcbd3c144696e580f3ca2cdc77d43766f9d7db2 as release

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
