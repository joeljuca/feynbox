FROM docker.io/library/alpine:3.25.1

RUN apk update && apk upgrade
RUN apk add --no-cache nodejs npm
RUN npm install -g @earendil-works/pi-coding-agent
RUN npm install -g @companion-ai/feynman
