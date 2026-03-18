#!/usr/bin/env bash
# Extract Active section from BOARD.md
sed -n '/^## Active/,/^## /p' docs/team/BOARD.md 2>/dev/null | head -60
