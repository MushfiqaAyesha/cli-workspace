#!/bin/bash

# Configuration
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17-openjdk
export ANDROID_HOME=$HOME/cli_workspace/android-dev/android-sdk
export PATH=$PATH:$JAVA_HOME/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

echo "Setting up Android Environment..."
echo "JAVA_HOME: $JAVA_HOME"
echo "ANDROID_HOME: $ANDROID_HOME"

# Ensure SDK directory exists
if [ ! -d "$ANDROID_HOME/cmdline-tools/latest/bin" ]; then
    echo "Error: Android Command Line Tools not found in $ANDROID_HOME"
    echo "Please ensure you have downloaded and extracted the tools."
    exit 1
fi

# Accept Licenses
echo "Accepting SDK Licenses..."
yes | sdkmanager --licenses --sdk_root=$ANDROID_HOME

# Install Components
echo "Installing Platform Tools, SDK Platform 34, and Build Tools..."
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0" --sdk_root=$ANDROID_HOME

echo "Setup Complete!"
