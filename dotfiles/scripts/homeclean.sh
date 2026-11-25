#!/usr/bin/env zsh
# Images
mv /home/joe/*.png /home/joe/Images 2>/dev/null
mv /home/joe/*.PNG /home/joe/Images 2>/dev/null
mv /home/joe/*.jpg /home/joe/Images 2>/dev/null
mv /home/joe/*.JPG /home/joe/Images 2>/dev/null
mv /home/joe/*.jpeg /home/joe/Images 2>/dev/null
mv /home/joe/*.JPEG /home/joe/Images 2>/dev/null
mv /home/joe/*.webp /home/joe/Images 2>/dev/null
mv /home/joe/*.WEBP /home/joe/Images 2>/dev/null
mv /home/joe/*hyprshot* /home/joe/Images/screenshots 2>/dev/null

# Videos
mv /home/joe/*.mp4 /home/joe/Videos 2>/dev/null
mv /home/joe/*.MP4 /home/joe/Videos 2>/dev/null
mv /home/joe/*.mov /home/joe/Videos 2>/dev/null
mv /home/joe/*.MOV /home/joe/Videos 2>/dev/null
mv /home/joe/*.avi /home/joe/Videos 2>/dev/null
mv /home/joe/*.AVI /home/joe/Videos 2>/dev/null
mv /home/joe/*.mkv /home/joe/Videos 2>/dev/null
mv /home/joe/*.MKV /home/joe/Videos 2>/dev/null
mv /home/joe/*.flv /home/joe/Videos 2>/dev/null
mv /home/joe/*.FLV /home/joe/Videos 2>/dev/null

# Documents
mv /home/joe/*.gcode /home/joe/3DP_Gcodes 2>/dev/null
mv /home/joe/*.GCODE /home/joe/3DP_Gcodes 2>/dev/null
mv /home/joe/*.stl /home/joe/3DP_Models 2>/dev/null
mv /home/joe/*.STL /home/joe/3DP_Models 2>/dev/null
mv /home/joe/*.step /home/joe/3DP_Models 2>/dev/null
mv /home/joe/*.STEP /home/joe/3DP_Models 2>/dev/null
mv /home/joe/*.pdf /home/joe/Documents 2>/dev/null

# Windows Touhou Cleanup
rm /home/joe/th*cfg 2>/dev/null
rm /home/joe/score*dat 2>/dev/null

# Garbage collection
command rm ~/.local/share/Trash/files/yazi-cwd*
