#!/bin/bash
7z x temp.zip -o./temp -y && \
for f in $(ls ./temp/cameraVoip_*.flv | sort -V); do ffmpeg -i $(echo -n "$f") $(echo -n "$f.mp3"); done && \
for f in $(ls ./temp/cameraVoip_*.mp3 | sort -V); do echo "file '$PWD/$f'"; done > list.txt && \
mkdir -p outputs && \
ffmpeg -y -f concat -safe 0 -i list.txt -c copy $(echo "$PWD/outputs/output_$(date '+%Y%m%d%H%M').mp3") ; \
rm -rf ./temp list.txt
