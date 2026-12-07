# AConnect2mp3
Download Adobe Connect based class recordings in mp3 format using curl and ffmpeg by bash scripts.



# Usage
To download and convert the class directly, run ./downloader.sh and enter your class link (including your session ID). If that fails, download the file manually using the link provided by the program and place it in the project directory. Then, run ./export_only.sh to convert it to an MP3 file. The file must be named temp.zip, or you will need to edit the script manually.

# Requirements
curl

ffmpeg

7z
