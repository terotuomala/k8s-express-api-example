# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:7cd060aa046702da869311ee1e03489472f985498a810ccd2bd5d926215ce21c as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:7cd060aa046702da869311ee1e03489472f985498a810ccd2bd5d926215ce21c as release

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
