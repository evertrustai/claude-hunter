---
name: hunter-update
description: Check for skill updates
---

# /hunter-update

Check for and apply updates to Claude Hunter skills.

## Instructions

1. Check the current installation:
   - Find the Claude Hunter installation directory
   - Read the current version from `.claude-plugin/plugin.json`
   - Count current skills
2. If installed via git clone:
   - Run `git fetch origin main`
   - Compare local vs remote
   - If updates available, ask user to confirm update
   - Run `git pull origin main`
3. Report what changed:
   - New skills added
   - Skills updated
   - Current total skill count
4. If not a git repository, suggest reinstalling:
   - Provide the install command for their platform
