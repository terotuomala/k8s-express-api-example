# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:a456d3b6566fab350837b6ea487a00261b297da744ea96ccd73ab8d7e0b98ff5 as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:a456d3b6566fab350837b6ea487a00261b297da744ea96ccd73ab8d7e0b98ff5 as release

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
