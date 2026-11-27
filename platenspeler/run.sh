#!/bin/sh
BRON=$(jq -r .bron /data/options.json)
# Wachtwoord wordt alleen intern gebruikt (ffmpeg -> Icecast), dus elke start een nieuw willekeurig.
PW=$(head -c 24 /dev/urandom | base64 | tr -dc A-Za-z0-9)
sed "s/WACHTWOORD/$PW/g" /icecast.xml > /tmp/icecast.xml
icecast -b -c /tmp/icecast.xml
sleep 2
echo "Bron: $BRON -> http://192.168.1.140:8000/platenspeler.mp3"
while true; do
  parec -d "$BRON" --format=s16le --rate=44100 --channels=2 \
    | ffmpeg -hide_banner -loglevel warning -f s16le -ar 44100 -ac 2 -i - \
        -c:a libmp3lame -b:a 320k -content_type audio/mpeg -ice_name Platenspeler \
        -f mp3 "icecast://source:$PW@127.0.0.1:8000/platenspeler.mp3"
  echo "Stream gestopt, opnieuw over 5 s"
  sleep 5
done
