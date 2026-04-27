#!/usr/bin/env bash
# validate-skills.sh — checks each skill in skills/ against the spec
# Run before submitting a PR: ./validate-skills.sh

set -euo pipefail

SKILLS_DIR="skills"
ERRORS=0
WARNINGS=0

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

error() { echo -e "${RED}ERROR${NC} [$1] $2"; ((ERRORS++)); }
warn()  { echo -e "${YELLOW}WARN${NC}  [$1] $2"; ((WARNINGS++)); }
ok()    { echo -e "${GREEN}OK${NC}    [$1] $2"; }

if [ ! -d "$SKILLS_DIR" ]; then
  echo "No skills/ directory found. Run from the repo root."
  exit 1
fi

for skill_dir in "$SKILLS_DIR"/*/; do
  skill_name=$(basename "$skill_dir")
  skill_md="$skill_dir/SKILL.md"

  # Check SKILL.md exists
  if [ ! -f "$skill_md" ]; then
    error "$skill_name" "SKILL.md not found"
    continue
  fi

  # Check frontmatter exists
  if ! head -1 "$skill_md" | grep -q "^---"; then
    error "$skill_name" "SKILL.md missing YAML frontmatter (must start with ---)"
    continue
  fi

  # Extract name from frontmatter
  fm_name=$(awk '/^---/{found++; next} found==1 && /^name:/{print $2; exit}' "$skill_md")

  # Check name matches folder
  if [ "$fm_name" != "$skill_name" ]; then
    error "$skill_name" "frontmatter name '$fm_name' does not match folder name '$skill_name'"
  else
    ok "$skill_name" "name matches folder"
  fi

  # Check description field exists (handles both inline and block scalar)
  if ! awk '/^---/{f++} f==1 && /^description:/{found=1} END{exit !found}' "$skill_md"; then
    error "$skill_name" "description field is missing in frontmatter"
  else
    ok "$skill_name" "description present"
  fi

  # Check file length
  line_count=$(wc -l < "$skill_md")
  if [ "$line_count" -gt 500 ]; then
    warn "$skill_name" "SKILL.md is $line_count lines (recommended max: 500)"
  else
    ok "$skill_name" "length OK ($line_count lines)"
  fi

  # Check for quality checklist
  if ! grep -q "Quality checklist" "$skill_md"; then
    warn "$skill_name" "no Quality checklist section found"
  else
    ok "$skill_name" "quality checklist present"
  fi

  # Check for rules section
  if ! grep -q "Writing rules\|Formatting Rules\|Rules" "$skill_md"; then
    warn "$skill_name" "no rules section found"
  else
    ok "$skill_name" "rules section present"
  fi

done

echo ""
echo "---"
echo "Errors: $ERRORS  Warnings: $WARNINGS"

if [ "$ERRORS" -gt 0 ]; then
  echo -e "${RED}Validation failed. Fix errors before submitting.${NC}"
  exit 1
else
  echo -e "${GREEN}Validation passed.${NC}"
  exit 0
fi
