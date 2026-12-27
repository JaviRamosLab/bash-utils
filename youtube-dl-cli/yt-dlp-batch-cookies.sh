yt-dlp -a "C:\Users\javiramoslab\Downloads\@youtube-dl\youtube.com\urls.txt" \
-o "C:\Users\javiramoslab\Downloads\@youtube-dl\youtube.com\Video\%(title)s-[@%(uploader)s]-%(id)s.%(ext)s" \
--cookies "C:\Users\javiramoslab\Downloads\@youtube-dl\youtube.com\cookies.txt" \
-f "bv*[height<=144]+ba[language^=en]/bv*[height<=144]+ba/b[height<=144]/b" --merge-output-format webm \
--write-info-json --write-description --write-thumbnail --add-metadata \
