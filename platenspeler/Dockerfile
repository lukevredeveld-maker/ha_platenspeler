FROM alpine:3.22
RUN apk add --no-cache icecast ffmpeg pulseaudio-utils jq
COPY run.sh icecast.xml /
CMD ["/bin/sh", "/run.sh"]
