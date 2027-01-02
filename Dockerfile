FROM docker.io/library/node:lts-trixie

RUN npm config set allow-scripts=@opencode/cli --location=user \
    && npm install -g @opencode/cli

RUN apt-get update && apt-get install -y --no-install-recommends \
    golang-go \
    jq \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/root/go/bin:${PATH}"

RUN go install git.b4mad.industries/agentic-forges/forgejo-mcp/v3@latest

ENTRYPOINT ["npx", "opencode"]
