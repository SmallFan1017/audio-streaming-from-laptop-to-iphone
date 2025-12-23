
@echo off
REM === 手動設定 ===
set MIC_NAME="@device_cm_{33D9A762-90C8-11D0-BD43-00A0C911CE86}\wave_{551EF9ED-7852-418F-9C1D-7B97D38AB082}"
set SOURCE_PASS=hackme
set ICECAST_URL=icecast://source:%SOURCE_PASS%@172.20.10.11:8000/stream.mp3

ffmpeg -f dshow -i audio="%MIC_NAME%" ^
 -ar 48000 -ac 1 -c:a libmp3lame -b:a 128k ^
 -content_type audio/mpeg -legacy_icecast 1 -f mp3 ^
 "%ICECAST_URL%"
