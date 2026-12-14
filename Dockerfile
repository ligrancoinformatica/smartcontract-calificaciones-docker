FROM node:22-bookworm-slim

LABEL org.opencontainers.image.title="Registro de Calificaciones"
LABEL org.opencontainers.image.authors="Hector Andres Machado Pico"
LABEL org.opencontainers.image.version="1.0.0"
LABEL org.opencontainers.image.description="Prototipo academico UTPL con Solidity y Hardhat"

WORKDIR /app

ENV HARDHAT_DISABLE_TELEMETRY_PROMPT=true

COPY package.json package-lock.json ./

RUN npm ci

COPY hardhat.config.js ./
COPY contracts/ ./contracts/
COPY test/ ./test/

RUN npm run compile

CMD ["npm", "test", "--", "--no-compile"]
