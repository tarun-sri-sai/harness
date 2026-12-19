FROM docker.io/library/node:lts-trixie

RUN npm config set allow-scripts=@opencode/cli --location=user \
    && npm install -g @opencode/cli

WORKDIR /app

ENTRYPOINT ["npx", "opencode"]
