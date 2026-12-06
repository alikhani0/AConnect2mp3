#!/bin/bash

read -rp "Enter the link of the class: " url

url="https://${url#*://}"
url="${url%%/\?*}/output/temp.zip?download=zip&"${url#*/\?}""
echo -e "\n\n##################################################\nDownloading $url\n##################################################"
curl $url > temp.zip && \
./export_only.sh
