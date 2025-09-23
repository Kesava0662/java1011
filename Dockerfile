# -------------------------------
# Build args for Java & Maven
# -------------------------------
ARG JAVA_VERSION=11
ARG MAVEN_VERSION=3.9.6
FROM maven:${MAVEN_VERSION}-eclipse-temurin-${JAVA_VERSION}

# -------------------------------
# Working directory
# -------------------------------
WORKDIR /app

# -------------------------------
# Copy Maven files first (for caching)
# -------------------------------
COPY pom.xml .
RUN mvn dependency:go-offline -B

# -------------------------------
# Copy source code
# -------------------------------
COPY src ./src

# -------------------------------
# Create report directories
# -------------------------------
RUN mkdir -p output/{ExtentReports/SparkReport,ExtentReports/PdfReport,ExtentReports/JsonReport,screenshots} && \
    chmod -R 777 output/

# -------------------------------
# Install Chrome + GUI stack
# -------------------------------
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget curl unzip git gnupg2 xvfb x11vnc x11-utils net-tools supervisor \
    xfce4 xfce4-terminal fonts-liberation dbus-x11 \
    libappindicator3-1 libasound2 libatk-bridge2.0-0 libcups2 libnspr4 libnss3 \
    libxcomposite1 libxdamage1 libxfixes3 libxrandr2 libxtst6 xdg-utils ca-certificates && \
    wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /usr/share/keyrings/google-linux-signing-keyring.gpg && \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-linux-signing-keyring.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list && \
    apt-get update && apt-get install -y google-chrome-stable && \
    git clone https://github.com/novnc/noVNC.git /app/novnc && \
    git clone https://github.com/novnc/websockify.git /app/novnc/utils/websockify && \
    rm -rf /var/lib/apt/lists/*

# -------------------------------
# Install matching ChromeDriver
# -------------------------------
RUN set -eux; \
    CHROME_VERSION=$(google-chrome --version | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1 || echo "0.0.0"); \
    echo ">>> Detected Chrome version: $CHROME_VERSION"; \
    MAJOR_VERSION=$(echo $CHROME_VERSION | cut -d. -f1); \
    DRIVER_VERSION=$(curl -sSfL "https://googlechromelabs.github.io/chrome-for-testing/LATEST_RELEASE_${MAJOR_VERSION}" || echo ""); \
    if [ -z "$DRIVER_VERSION" ]; then \
        echo "⚠️ Could not detect matching ChromeDriver, falling back to latest"; \
        DRIVER_VERSION=$(curl -sSfL https://googlechromelabs.github.io/chrome-for-testing/LATEST_RELEASE); \
    fi; \
    echo ">>> Using ChromeDriver version: $DRIVER_VERSION"; \
    wget -q -O /tmp/chromedriver.zip https://storage.googleapis.com/chrome-for-testing-public/${DRIVER_VERSION}/linux64/chromedriver-linux64.zip; \
    unzip -q /tmp/chromedriver.zip -d /tmp; \
    mv /tmp/chromedriver-linux64/chromedriver /usr/local/bin/chromedriver; \
    chmod +x /usr/local/bin/chromedriver; \
    ln -sf /usr/local/bin/chromedriver /chromedriver; \
    rm -rf /tmp/chromedriver*

# -------------------------------
# Environment
# -------------------------------
ENV CHROME_BIN="/usr/bin/google-chrome"
ENV CHROMEDRIVER="/usr/local/bin/chromedriver"
ENV PATH="$PATH:/usr/local/bin:/"
ENV NO_AT_BRIDGE=1
ENV DISPLAY=:99

# -------------------------------
# Verify Chrome + Driver
# -------------------------------
RUN google-chrome --version && chromedriver --version

# -------------------------------
# Startup script
# -------------------------------
COPY startup.sh /app/startup.sh
RUN chmod +x /app/startup.sh

# -------------------------------
# Ports
# -------------------------------
EXPOSE 5900 6080

# -------------------------------
# Entrypoint
# -------------------------------
CMD ["/app/startup.sh"]
