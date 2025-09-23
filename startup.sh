#!/bin/bash
set -e
# ---------------------------
# Environment Variables
# ---------------------------
export DISPLAY=:99
export PATH=$PATH:/usr/local/bin:/usr/bin
export CHROMEDRIVER=/usr/local/bin/chromedriver
APP_DIR=/app
# ---------------------------
# Start Xvfb (virtual display)
# ---------------------------
echo ">>> Starting Xvfb..."
Xvfb :99 -screen 0 1920x1080x24 &
sleep 2
echo "✅ Xvfb running on :99"
# ---------------------------
# Start dbus (required for Chrome/Firefox)
# ---------------------------
echo ">>> Starting dbus..."
mkdir -p /var/run/dbus
dbus-daemon --system --address=unix:path=/var/run/dbus/system_bus_socket \
  --nofork --nopidfile > $APP_DIR/dbus.log 2>&1 &
sleep 1
echo "✅ dbus running"
# ---------------------------
# Start x11vnc
# ---------------------------
echo ">>> Starting x11vnc..."
x11vnc -display :99 -forever -nopw -rfbport 5900 -shared > $APP_DIR/x11vnc.log 2>&1 &
sleep 2
echo "✅ x11vnc running on port 5900"
# ---------------------------
# Start noVNC
# ---------------------------
echo ">>> Starting noVNC..."
$APP_DIR/novnc/utils/novnc_proxy --vnc localhost:5900 --listen 6080 > $APP_DIR/novnc.log 2>&1 &
sleep 2
echo "✅ noVNC running on port 6080 (http://localhost:6080)"
# ---------------------------
# Start XFCE Desktop
# ---------------------------
echo ">>> Starting XFCE Desktop..."
startxfce4 > $APP_DIR/xfce.log 2>&1 &
sleep 15  # allow XFCE to fully start
echo "✅ XFCE started on :99"
# ---------------------------
# Verify ChromeDriver
# ---------------------------
echo ">>> Checking ChromeDriver..."
ls -l /usr/local/bin/chromedriver || echo "❌ Missing chromedriver!"
# ---------------------------
# Run Maven Selenium Tests in XFCE Terminal
# ---------------------------
echo ">>> Running Selenium tests..."
xfce4-terminal --hold -e "bash -c 'cd $APP_DIR && mvn test; exec bash'" &
# ---------------------------
# Open latest ExtentReport in Chrome after tests
# ---------------------------
(
  # wait for test completion (adjust if needed)
  sleep 60
  latest_report=$(ls -td $APP_DIR/target/output/ExtentReports/SparkReport/* 2>/dev/null | head -1)
  if [ -n "$latest_report" ]; then
    echo ">>> Opening ExtentReport in Chrome..."
    google-chrome --display=:99 \
      --no-sandbox \
      --disable-gpu \
      --disable-software-rasterizer \
      --window-size=1920,1080 \
      "file://$latest_report/index.html" &
  else
    echo "⚠️ No report found. Check Maven logs."
  fi
) &
# ---------------------------
# Keep container alive
# ---------------------------
echo ">>> Container setup complete. XFCE GUI running via noVNC at http://localhost:6080"
#tail -f /dev/null
