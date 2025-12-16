#!/bin/bash

set -euo pipefail
LOG_FILE="/opt/devops-project/setup_$(date +%Y%m%d_%H%M%S).log"

exec > >(tee -a "$LOG_FILE") 2>&1

echo "=============="
echo "Download starting: $(date)"
echo "Log file: $LOG_FILE"
echo "=============="

echo "[1/4] updating system..."
sudo apt-get update -y
sudo apt-get update -y
echo "System was updated"

echo "[2/4] installing java 17..."
sudo apt-get install -y openjdk-17-jdk
echo "java 17 was installed"

echo "[3/4] installing gradle..."

GRADLE_VERSION="8.7"
GRADLE_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"

wget -q -O /tmp/gradle.zip "$GRADLE_URL"

sudo unzip -q -d /opt /tmp/gradle.zip

sudo ln -sf "/opt/gradle-${GRADLE_VERSION}/bin/gradle" /usr/local/bin/gradle

rm -f /tmp/gradle.zip
echo "gradle ${GRADLE_VERSION} installed"

echo "[4/4] isntalling Git..."
sudo apt-get install -y git
echo "Git was installed"

echo "=========="
echo "checking isntalled verisons:"
echo "=========="

echo "Java:"
java -version 2>&1 | head -n 3

echo ""
echo "Gradle:"
gradle --version | head -n 4

echo ""
echo "Git:"
git --version

echo ""
echo "=========="
echo "Installed successful $(date)"
echo "log saved in: $LOG_FILE"
echo "=========="

echo "" >> "$LOG_FILE"
echo "=== Installed versions ===" >> "$LOG_FILE"
java -version 2>&1 | head -n 3 >> "$LOG_FILE"
gradle --version | head -n 4 >> "$LOG_FILE"
git --version >> "$LOG_FILE"
