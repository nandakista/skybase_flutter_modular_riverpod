# Optional Shell Aliases for Code Generation
# Add these to your ~/.bashrc or ~/.zshrc for quick access

# Usage after adding to .bashrc/.zshrc:
#   source ~/.bashrc  (or source ~/.zshrc)
#   gen              # Opens the interactive menu
#   gen-all          # Generates all code
#   gen-riverpod     # Generates Riverpod only
#   gen-watch        # Starts watch mode

# Get the project root (adjust if needed)
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Main generate command (interactive)
alias gen="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh"

# Quick shortcuts
alias gen-all="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '1'"
alias gen-riverpod="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '2'"
alias gen-freezed="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '3'"
alias gen-json="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '4'"
alias gen-drift="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '5'"
alias gen-assets="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '6'"
alias gen-common="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '7'"
alias gen-clean="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '8'"
alias gen-watch="cd \"$PROJECT_ROOT\" && ./scripts/generate.sh <<< '9'"

# Show help
alias gen-help="cat \"$PROJECT_ROOT/scripts/QUICK_REFERENCE.md\""

echo "✓ JAPFA QCSHARP code generation aliases loaded!"
echo "  Type 'gen' to open the menu"
echo "  Type 'gen-help' to see quick reference"
