# syntax=docker/dockerfile:1
FROM chainguard/node@sha256:e928b3bf38b886c2e9db6e31e592372f26b29a15558c259dc57d94b8fce06d0b as build

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --production

COPY . .


FROM chainguard/node@sha256:e928b3bf38b886c2e9db6e31e592372f26b29a15558c259dc57d94b8fce06d0b as release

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
