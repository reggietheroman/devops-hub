#!/usr/bin/env bash

set -u

TOOLS=("git" "sops" "age")

echo "Checking required local tools..."
echo

for tool in "${TOOLS[@]}"; do
  if command -v "$tool" >/dev/null 2>&1; then
    version="$("$tool" --version 2>/dev/null | head -n 1)"
    printf "✅ %-6s installed" "$tool"

    if [ -n "$version" ]; then
      printf " - %s" "$version"
    fi

    printf "\n"
  else
    printf "❌ %-6s NOT installed\n" "$tool"

    case "$tool" in
      git)
        echo "   Hint: install Git using your OS package manager."
        echo "   Debian/Ubuntu: sudo apt update && sudo apt install -y git"
        echo "   macOS (Homebrew): brew install git"
        ;;
      sops)
        echo "   Hint: install SOPS from the official project:"
        echo "   https://github.com/getsops/sops"
        echo "   Debian/Ubuntu (manual or package source depending on distro)"
        echo "   macOS (Homebrew): brew install sops"
        ;;
      age)
        echo "   Hint: install age from the official project:"
        echo "   https://github.com/FiloSottile/age"
        echo "   Debian/Ubuntu: sudo apt update && sudo apt install -y age"
        echo "   macOS (Homebrew): brew install age"
        ;;
    esac
  fi
done

echo
