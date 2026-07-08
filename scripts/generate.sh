#!/bin/bash

# Code Generation Script for JAPFA QCSHARP
# Allows selective code generation to save time

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if FVM is being used
USE_FVM=false
if [ -f ".fvm/fvm_config.json" ] || [ -f ".fvmrc" ]; then
    if command -v fvm &> /dev/null; then
        USE_FVM=true
        echo -e "${GREEN}✓ FVM detected and will be used${NC}"
    else
        echo -e "${YELLOW}⚠ FVM config found but fvm command not available${NC}"
        echo -e "${YELLOW}  Install FVM or the script will use regular flutter${NC}"
    fi
fi

# Set flutter command based on FVM detection
if [ "$USE_FVM" = true ]; then
    FLUTTER_CMD="fvm flutter"
    echo -e "${BLUE}Using: fvm flutter${NC}"
else
    FLUTTER_CMD="flutter"
    echo -e "${BLUE}Using: flutter${NC}"
fi

echo ""
echo -e "${BLUE}╔═══════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║         JAPFA QCSHARP - Code Generation Script          ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════╝${NC}"
echo ""

# Display menu
echo -e "${YELLOW}Select what to generate:${NC}"
echo ""
echo "  1) All (Riverpod, Freezed, JSON, Drift, Assets)"
echo "  2) Riverpod only (*.g.dart for providers)"
echo "  3) Freezed only (*.freezed.dart for models)"
echo "  4) JSON Serializable only (*.g.dart for JSON)"
echo "  5) Drift only (*.drift.dart for database)"
echo "  6) Assets only (flutter_gen)"
echo "  7) Riverpod + Freezed + JSON"
echo "  8) Clean and rebuild all"
echo "  9) Watch mode (all)"
echo " 10) Slang only (i18n translations)"
echo "  0) Exit"
echo ""
echo -n "Enter your choice [1-10, 0]: "
read choice

echo ""

case $choice in
    1)
        echo -e "${GREEN}→ Generating all code...${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs
        ;;
    2)
        echo -e "${GREEN}→ Generating Riverpod code only (*.g.dart)...${NC}"
        echo -e "${YELLOW}  This will generate provider files${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/**/providers/*.g.dart"
        ;;
    3)
        echo -e "${GREEN}→ Generating Freezed code only (*.freezed.dart)...${NC}"
        echo -e "${YELLOW}  This will generate model files${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/**/models/*.freezed.dart"
        ;;
    4)
        echo -e "${GREEN}→ Generating JSON Serializable code only (*.g.dart)...${NC}"
        echo -e "${YELLOW}  This will generate JSON serialization files${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/**/models/*.g.dart"
        ;;
    5)
        echo -e "${GREEN}→ Generating Drift code only (*.drift.dart)...${NC}"
        echo -e "${YELLOW}  This will generate database files${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/core/database/**.drift.dart"
        ;;
    6)
        echo -e "${GREEN}→ Generating Assets only (flutter_gen)...${NC}"
        echo -e "${YELLOW}  This will generate asset references${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/gen/assets.gen.dart"
        ;;
    7)
        echo -e "${GREEN}→ Generating Riverpod + Freezed + JSON code...${NC}"
        echo -e "${YELLOW}  This will generate providers, models, and JSON files${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs \
            --build-filter="lib/**/*.g.dart" --build-filter="lib/**/*.freezed.dart"
        ;;
    8)
        echo -e "${GREEN}→ Cleaning and rebuilding all code...${NC}"
        echo -e "${YELLOW}  Step 1: Cleaning...${NC}"
        $FLUTTER_CMD clean
        echo -e "${YELLOW}  Step 2: Getting dependencies...${NC}"
        $FLUTTER_CMD pub get
        echo -e "${YELLOW}  Step 3: Generating all code...${NC}"
        $FLUTTER_CMD pub run build_runner build --delete-conflicting-outputs
        ;;
    9)
        echo -e "${GREEN}→ Starting watch mode (all generators)...${NC}"
        echo -e "${YELLOW}  Files will be regenerated automatically on save${NC}"
        echo -e "${YELLOW}  Press Ctrl+C to stop${NC}"
        echo ""
        $FLUTTER_CMD pub run build_runner watch --delete-conflicting-outputs
        ;;
    10)
        echo -e "${GREEN}→ Generating Slang translations only...${NC}"
        echo -e "${YELLOW}  This will generate i18n translation files${NC}"
        $FLUTTER_CMD pub run slang
        ;;
    0)
        echo -e "${BLUE}Exiting...${NC}"
        exit 0
        ;;
    *)
        echo -e "${RED}Invalid choice!${NC}"
        exit 1
        ;;
esac

echo ""
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Code generation completed successfully!${NC}"
else
    echo -e "${RED}✗ Code generation failed!${NC}"
    exit 1
fi
