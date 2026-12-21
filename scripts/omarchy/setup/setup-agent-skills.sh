#!/usr/bin/env bash

set -e

echo "Fetching agent skills..."

skills_dir="configurations/agents/.agents/skills"

mkdir -p "$skills_dir/find-skills" "$skills_dir/frontend-design"

curl --fail --location --silent --show-error \
    "https://raw.githubusercontent.com/vercel-labs/skills/main/skills/find-skills/SKILL.md" \
    --output "$skills_dir/find-skills/SKILL.md"

curl --fail --location --silent --show-error \
    "https://raw.githubusercontent.com/anthropics/skills/main/skills/frontend-design/SKILL.md" \
    --output "$skills_dir/frontend-design/SKILL.md"

curl --fail --location --silent --show-error \
    "https://raw.githubusercontent.com/anthropics/skills/main/skills/frontend-design/LICENSE.txt" \
    --output "$skills_dir/frontend-design/LICENSE.txt"
