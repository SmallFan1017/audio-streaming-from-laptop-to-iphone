
@echo off
REM === 手動設定 ===
set MIC_NAME="@device_cm_{33D9A762-90C8-11D0-BD43-00A0C911CE86}\wave_{551EF9ED-7852-418F-9C1D-7B97D38AB082}"
set RTSP_URL=rtsp://172.20.10.11:8554/mic
ffmpeg -f dshow -audio_buffer_size 5 -i audio="%MIC_NAME%" ^
 -c:a aac -b:a 96k -ar 44100 -ac 1 ^
 -fflags nobuffer ^
 -probesize 32 -analyzeduration 0 ^
 -flush_packets 1 ^
 -f rtsp -rtsp_transport tcp ^
 "%RTSP_URL%"