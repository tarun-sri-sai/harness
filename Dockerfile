FROM docker.io/library/node:lts-trixie

RUN npm config set allow-scripts=@opencode/cli --location=user \
    && npm install -g @opencode/cli

RUN apt-get update && apt-get install -y --no-install-recommends \
  ffmpeg \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ENTRYPOINT ["npx", "opencode"]
