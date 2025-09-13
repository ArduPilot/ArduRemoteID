#!/bin/bash

# Detect operating system
OS=$(uname -s)

# Install Python dependencies
python3 -m pip install setuptools
python3 -m pip install empy==3.3.4
python3 -m pip install pymavlink
python3 -m pip install dronecan
python3 -m pip install pyserial
python3 -m pip install pexpect

# Install pymonocypher with version compatible for Python 3.8
python3 -m pip install pymonocypher==3.1.3.2

# Handle Arduino CLI installation based on OS
if [ "$OS" = "Darwin" ]; then
  echo "macOS detected - checking for Homebrew and arduino-cli installation..."

  # Check if Homebrew is installed
  if ! command -v brew &>/dev/null; then
    echo "Error: Homebrew is not installed. Please install Homebrew first:"
    echo "/bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
    exit 1
  fi

  # Check if arduino-cli is installed
  if ! command -v arduino-cli &>/dev/null; then
    echo "Installing arduino-cli via Homebrew..."
    brew install arduino-cli
  else
    echo "arduino-cli is already installed"
  fi

elif [ "$OS" = "Linux" ]; then
  echo "Linux detected - downloading arduino-cli..."

  # Check if wget is available, if not try curl
  if command -v wget &>/dev/null; then
    wget https://downloads.arduino.cc/arduino-cli/arduino-cli_0.27.1_Linux_64bit.tar.gz
  elif command -v curl &>/dev/null; then
    curl -L -o arduino-cli_0.27.1_Linux_64bit.tar.gz https://downloads.arduino.cc/arduino-cli/arduino-cli_0.27.1_Linux_64bit.tar.gz
  else
    echo "Error: Neither wget nor curl is available. Please install one of them."
    exit 1
  fi

  mkdir -p bin
  (cd bin && tar xvzf ../arduino-cli_0.27.1_Linux_64bit.tar.gz)

else
  echo "Unsupported operating system: $OS"
  exit 1
fi

echo "Build environment installation completed for $OS"
