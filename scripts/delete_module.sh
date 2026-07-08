#!/bin/bash

# ==============================================================================
# Flutter Module Deletion Script for QCSHARP Mobile Monorepo
# ==============================================================================
# This script safely deletes a Flutter module and cleans up:
# - Module directory
# - Workspace configuration in pubspec.yaml
# - Router registration in app_router.dart
# - Runs melos bootstrap to update workspace
#
# Usage: ./scripts/delete_module.sh
# ==============================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Project root directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ==============================================================================
# Helper Functions
# ==============================================================================

print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Convert snake_case to PascalCase
to_pascal_case() {
    echo "$1" | awk -F_ '{for(i=1;i<=NF;i++){$i=toupper(substr($i,1,1)) substr($i,2)}} 1' OFS=''
}

# ==============================================================================
# User Input Functions
# ==============================================================================

select_package_type() {
    print_header "Select Package Type"
    echo ""
    echo "1) features    - Feature modules"
    echo "2) core        - Core infrastructure packages"
    echo "3) shared      - Shared resources packages"
    echo "4) utilities   - Utility packages"
    echo ""
    
    while true; do
        read -p "Enter your choice (1-4): " choice
        case $choice in
            1) PACKAGE_TYPE="features"; break;;
            2) PACKAGE_TYPE="core"; break;;
            3) PACKAGE_TYPE="shared"; break;;
            4) PACKAGE_TYPE="utilities"; break;;
            *) print_error "Invalid choice. Please enter 1-4.";;
        esac
    done
    
    print_success "Selected package type: ${PACKAGE_TYPE}"
    echo ""
}

list_available_packages() {
    print_header "Available Packages in ${PACKAGE_TYPE}"
    echo ""
    
    PACKAGES_DIR="${PROJECT_ROOT}/packages/${PACKAGE_TYPE}"
    
    if [ ! -d "$PACKAGES_DIR" ]; then
        print_error "No packages directory found for type: ${PACKAGE_TYPE}"
        exit 1
    fi
    
    # List all directories in the package type
    AVAILABLE_PACKAGES=()
    INDEX=1
    
    for dir in "$PACKAGES_DIR"/*/ ; do
        if [ -d "$dir" ]; then
            package_name=$(basename "$dir")
            AVAILABLE_PACKAGES+=("$package_name")
            echo "${INDEX}) ${package_name}"
            ((INDEX++))
        fi
    done
    
    if [ ${#AVAILABLE_PACKAGES[@]} -eq 0 ]; then
        print_warning "No packages found in ${PACKAGE_TYPE}"
        exit 0
    fi
    
    echo ""
}

select_package_to_delete() {
    while true; do
        read -p "Enter package number to delete (or 'q' to quit): " choice
        
        if [ "$choice" = "q" ] || [ "$choice" = "Q" ]; then
            print_warning "Deletion cancelled."
            exit 0
        fi
        
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le ${#AVAILABLE_PACKAGES[@]} ]; then
            PACKAGE_NAME="${AVAILABLE_PACKAGES[$((choice-1))]}"
            MODULE_NAME=$(to_pascal_case "$PACKAGE_NAME")
            break
        else
            print_error "Invalid choice. Please enter a valid number."
        fi
    done
    
    print_success "Selected package: ${PACKAGE_NAME}"
    echo ""
}

confirm_deletion() {
    print_header "⚠️  DANGER ZONE ⚠️"
    echo ""
    print_warning "You are about to DELETE the following module:"
    echo ""
    echo "Package Type:        ${PACKAGE_TYPE}"
    echo "Package Name:        ${PACKAGE_NAME}"
    echo "Location:            packages/${PACKAGE_TYPE}/${PACKAGE_NAME}"
    echo ""
    print_error "This action CANNOT be undone!"
    echo ""
    print_info "The following will be removed:"
    print_info "  • Module directory and all files"
    print_info "  • Entry from workspace configuration"
    print_info "  • Router registration from app_router.dart"
    echo ""
    
    read -p "Type 'DELETE' (in uppercase) to confirm: " confirm
    if [ "$confirm" != "DELETE" ]; then
        print_warning "Deletion cancelled. Module was NOT deleted."
        exit 0
    fi
    echo ""
}

# ==============================================================================
# Deletion Functions
# ==============================================================================

delete_module_directory() {
    print_header "Deleting Module Directory"
    
    PACKAGE_PATH="${PROJECT_ROOT}/packages/${PACKAGE_TYPE}/${PACKAGE_NAME}"
    
    if [ ! -d "$PACKAGE_PATH" ]; then
        print_error "Module directory not found: ${PACKAGE_PATH}"
        return 1
    fi
    
    rm -rf "$PACKAGE_PATH"
    print_success "Deleted module directory: ${PACKAGE_PATH}"
    echo ""
}

remove_from_workspace() {
    print_header "Removing from Workspace Configuration"
    
    PUBSPEC_PATH="${PROJECT_ROOT}/pubspec.yaml"
    WORKSPACE_ENTRY="  - packages/${PACKAGE_TYPE}/${PACKAGE_NAME}"
    
    if ! grep -q "$WORKSPACE_ENTRY" "$PUBSPEC_PATH"; then
        print_warning "Module not found in workspace configuration"
        return 0
    fi
    
    # Remove the line from pubspec.yaml (escape forward slashes for BSD sed)
    ESCAPED_ENTRY=$(echo "$WORKSPACE_ENTRY" | sed 's/\//\\\//g')
    sed -i.bak "/$ESCAPED_ENTRY/d" "$PUBSPEC_PATH"
    rm "${PUBSPEC_PATH}.bak"
    
    print_success "Removed from workspace configuration"
    echo ""
}

remove_from_app_router() {
    print_header "Removing from App Router"
    
    APP_ROUTER_PATH="${PROJECT_ROOT}/packages/utilities/app_routes/lib/src/app_router.dart"
    
    if [ ! -f "$APP_ROUTER_PATH" ]; then
        print_warning "app_router.dart not found, skipping router cleanup"
        return 0
    fi
    
    # Remove import line (escape forward slashes and special chars)
    IMPORT_LINE="import 'package:${PACKAGE_NAME}\/${PACKAGE_NAME}.dart';"
    ESCAPED_IMPORT=$(echo "$IMPORT_LINE" | sed 's/\//\\\//g' | sed 's/:/\\:/g')
    if grep -q "$IMPORT_LINE" "$APP_ROUTER_PATH"; then
        sed -i.bak "/$ESCAPED_IMPORT/d" "$APP_ROUTER_PATH"
        print_success "Removed import from app_router.dart"
    fi
    
    # Remove router registration line
    ROUTER_LINE="...${MODULE_NAME}Router.routes(),"
    if grep -q "$ROUTER_LINE" "$APP_ROUTER_PATH"; then
        ESCAPED_ROUTER=$(echo "$ROUTER_LINE" | sed 's/\./\\./g')
        sed -i.bak "/$ESCAPED_ROUTER/d" "$APP_ROUTER_PATH"
        print_success "Removed router registration from app_router.dart"
    fi
    
    # Clean up backup file
    rm -f "${APP_ROUTER_PATH}.bak"
    
    echo ""
}

run_melos_bootstrap() {
    print_header "Running Melos Bootstrap"
    
    cd "$PROJECT_ROOT"
    
    if ! command -v melos &> /dev/null; then
        print_error "Melos not found. Please install melos first."
        print_info "Run: dart pub global activate melos"
        return 1
    fi
    
    print_info "Running: melos bootstrap"
    melos bootstrap
    
    print_success "Melos bootstrap completed"
    echo ""
}

# ==============================================================================
# Main Execution
# ==============================================================================

main() {
    clear
    print_header "Flutter Module Deletion - QCSHARP Mobile"
    echo ""
    print_warning "This script will DELETE a module and clean up all references."
    echo ""
    
    # Step 1: Select package type
    select_package_type
    
    # Step 2: List available packages
    list_available_packages
    
    # Step 3: Select package to delete
    select_package_to_delete
    
    # Step 4: Confirm deletion
    confirm_deletion
    
    # Step 5: Delete module directory
    delete_module_directory
    
    # Step 6: Remove from workspace
    remove_from_workspace
    
    # Step 7: Remove from app router
    remove_from_app_router
    
    # Step 8: Run melos bootstrap
    run_melos_bootstrap
    
    # Success message
    print_header "Module Deletion Complete!"
    echo ""
    print_success "Module '${PACKAGE_NAME}' has been deleted successfully!"
    echo ""
    print_info "Cleaned up:"
    print_info "  ✓ Module directory removed"
    print_info "  ✓ Workspace configuration updated"
    print_info "  ✓ App router cleaned up"
    print_info "  ✓ Melos workspace refreshed"
    echo ""
}

# Run main function
main
