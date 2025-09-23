FROM maven:3.9.6-eclipse-temurin-11

# -------------------------------
# Working directory
# -------------------------------
WORKDIR /app

# Copy pom first to leverage Docker cache
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source
COPY src ./src

# Create report folders
RUN mkdir -p output/ExtentReports/SparkReport \
             output/ExtentReports/PdfReport \
             output/ExtentReports/JsonReport \
             output/screenshots && \
    chmod -R 777 output/

# -------------------------------
# Install Chrome + GUI stack + VNC/noVNC
# -------------------------------
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        wget curl unzip git gnupg2 \
        xvfb x11vnc x11-utils \
        net-tools supervisor \
        xfce4 xfce4-terminal \
        libappindicator3-1 libasound2 libatk-bridge2.0-0 \
        libcups2 libnspr4 libnss3 \
        libxcomposite1 libxdamage1 libxfixes3 libxrandr2 libxtst6 \
        fonts-liberation xdg-utils ca-certificates dbus-x11 && \
    wget -q -O - https://dl.google.com/linux/linux_signing_key.pub \
      | gpg --dearmor -o /usr/share/keyrings/google-linux-signing-keyring.gpg && \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-linux-signing-keyring.gpg] http://dl.google.com/linux/chrome/deb/ stable main" \
        > /etc/apt/sources.list.d/google-chrome.list && \
    apt-get update && \
    apt-get install -y google-chrome-stable && \
    # Install noVNC
    git clone https://github.com/novnc/noVNC.git /app/novnc && \
    git clone https://github.com/novnc/websockify.git /app/novnc/utils/websockify && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# -------------------------------
# Install matching ChromeDriver
# -------------------------------
RUN set -eux; \
    CHROME_VERSION=$(google-chrome --version | grep -oP '[0-9]+\.[0-9]+\.[0-9]+' | head -1 || echo "0.0.0"); \
    echo ">>> Detected Chrome version: ${CHROME_VERSION}"; \
    MAJOR_VERSION=$(echo "${CHROME_VERSION}" | cut -d. -f1 || echo "0"); \
    DRIVER_VERSION=$(curl -sSfL "https://googlechromelabs.github.io/chrome-for-testing/LATEST_RELEASE_${MAJOR_VERSION}" || true); \
    if [ -z "${DRIVER_VERSION}" ]; then \
      echo "⚠️ Could not get driver for major ${MAJOR_VERSION}, falling back to LATEST_RELEASE"; \
      DRIVER_VERSION=$(curl -sSfL "https://googlechromelabs.github.io/chrome-for-testing/LATEST_RELEASE" || true); \
    fi; \
    if [ -z "${DRIVER_VERSION}" ]; then \
      echo "❌ Failed to obtain a ChromeDriver version"; exit 1; \
    fi; \
    echo ">>> Using ChromeDriver version: ${DRIVER_VERSION}"; \
    URL="https://storage.googleapis.com/chrome-for-testing-public/${DRIVER_VERSION}/linux64/chromedriver-linux64.zip"; \
    echo ">>> Download URL: ${URL}"; \
    curl -fSL -o /tmp/chromedriver.zip "${URL}"; \
    unzip -q /tmp/chromedriver.zip -d /tmp; \
    mv /tmp/chromedriver-linux64/chromedriver /usr/local/bin/chromedriver; \
    chmod +x /usr/local/bin/chromedriver; \
    ln -sf /usr/local/bin/chromedriver /chromedriver; \
    rm -rf /tmp/chromedriver*

# -------------------------------
# Environment variables
# -------------------------------
ENV CHROME_BIN="/usr/bin/google-chrome"
ENV CHROMEDRIVER="/usr/local/bin/chromedriver"
ENV PATH="$PATH:/usr/local/bin:/"
ENV NO_AT_BRIDGE=1

# Verify Chrome + Driver
RUN google-chrome --version && chromedriver --version && ls -l /chromedriver

# -------------------------------
# Copy startup script
# -------------------------------
COPY startup.sh /app/startup.sh
RUN chmod +x /app/startup.sh

# -------------------------------
# Ports
# -------------------------------
EXPOSE 5900 6080

# -------------------------------
# Default CMD
# -------------------------------
CMD ["/app/startup.sh"]
