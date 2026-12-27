#!/bin/bash
set -e

# 1. svnserve
/usr/local/subversion/bin/entrypoint_svnserve.sh &
PID_SVNSERVE=$!

# 2. Apache
/usr/local/subversion/bin/entrypoint_httpd.sh &
PID_HTTPD=$!


# stop signal
term_handler() {
  echo "Stopping Apache and svnserve..."
  kill -TERM "$PID_SVNSERVE" "$PID_HTTPD" 2>/dev/null || true
  wait "$PID_SVNSERVE" "$PID_HTTPD"       2>/dev/null || true
  exit 0
}
trap 'term_handler' SIGTERM SIGINT

# wait
wait -n

echo "One of the processes exited. Shutting down..."
kill -TERM "$PID_SVNSERVE" "$PID_HTTPD" 2>/dev/null || true
wait "$PID_SVNSERVE" "$PID_HTTPD"       2>/dev/null || true
exit 1
