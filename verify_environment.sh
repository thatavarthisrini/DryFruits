#!/bin/bash

# DryFruit Marketplace - Environment Verification Script
# This script checks that all development requirements are installed
# and properly configured.

echo "=========================================="
echo "DryFruit Marketplace - Environment Check"
echo "=========================================="
echo ""

PASSED=0
FAILED=0

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check function
check_command() {
    local cmd=$1
    local display=$2
    
    if command -v $cmd &> /dev/null; then
        version=$($cmd --version 2>&1 | head -n 1)
        echo -e "${GREEN}✓${NC} $display: $version"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} $display: NOT FOUND"
        ((FAILED++))
    fi
}

# Check Flutter
echo "Checking Flutter SDK..."
if command -v flutter &> /dev/null; then
    flutter_version=$(flutter --version | head -n 1)
    echo -e "${GREEN}✓${NC} Flutter: $flutter_version"
    ((PASSED++))
else
    echo -e "${RED}✗${NC} Flutter: NOT FOUND"
    ((FAILED++))
fi
echo ""

# Check Dart
echo "Checking Dart SDK..."
if command -v dart &> /dev/null; then
    dart_version=$(dart --version 2>&1)
    echo -e "${GREEN}✓${NC} Dart: $dart_version"
    ((PASSED++))
else
    echo -e "${RED}✗${NC} Dart: NOT FOUND"
    ((FAILED++))
fi
echo ""

# Check Git
echo "Checking Version Control..."
check_command "git" "Git"
echo ""

# Check Android SDK
echo "Checking Android Development..."
if [ -n "$ANDROID_HOME" ]; then
    echo -e "${GREEN}✓${NC} Android SDK: $ANDROID_HOME"
    ((PASSED++))
else
    echo -e "${YELLOW}⚠${NC} Android SDK: ANDROID_HOME not set"
    ((FAILED++))
fi
echo ""

# Check iOS (macOS only)
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Checking iOS Development (macOS)..."
    if command -v xcode-select &> /dev/null; then
        xcode_path=$(xcode-select --print-path)
        echo -e "${GREEN}✓${NC} Xcode: $xcode_path"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} Xcode: NOT FOUND"
        ((FAILED++))
    fi
    
    if command -v pod &> /dev/null; then
        pod_version=$(pod --version)
        echo -e "${GREEN}✓${NC} CocoaPods: $pod_version"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} CocoaPods: NOT FOUND"
        ((FAILED++))
    fi
    echo ""
fi

# Run Flutter Doctor
echo "Running Flutter Doctor..."
echo ""
flutter doctor

echo ""
echo "=========================================="
echo "Summary"
echo "=========================================="
echo -e "${GREEN}Passed: $PASSED${NC}"
echo -e "${RED}Failed: $FAILED${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed! Your environment is ready.${NC}"
    exit 0
else
    echo -e "${RED}✗ Some checks failed. See above for details.${NC}"
    exit 1
fi
