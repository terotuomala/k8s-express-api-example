# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:d710ce37bb57df41e52d69ee54f77292ff46c88b43eb07ce976612871edd021e as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:d710ce37bb57df41e52d69ee54f77292ff46c88b43eb07ce976612871edd021e as release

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
