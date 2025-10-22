WATCH_DIR="/var/www/html"
LOGFILE="/var/www/logid/logs.log"
inotifywait -m -e open,close_write,modify "$WATCH_DIR" --format '%T %w %e %f' --timefmt '%Y-%m-%d %H:%M:%S' | while read datetime dir event file; do
   echo "$datetime - Event: $event on file: $file in directory: $dir" >> "$LOGFILE"
done
