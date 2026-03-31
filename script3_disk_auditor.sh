#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Ishan Gupta | Course: Open Source Software
# Description: Loops through important Linux directories and
#              reports their permissions, ownership, and size.
#              Also checks Git's specific directories.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share" "/var")

echo "================================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "================================================================"
printf "  %-20s %-20s %-12s %-10s\n" "Directory" "Owner:Group" "Permissions" "Size"
echo "  --------------------------------------------------------------------"

# --- For loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do
    # Check if the directory actually exists on this system
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using ls and awk
        # ls -ld format: permissions links owner group size date name
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')      # e.g. drwxr-xr-x
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')      # owner user
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')      # owner group

        # Get directory size (2>/dev/null suppresses permission errors)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "  %-20s %-20s %-12s %-10s\n" "$DIR" "$OWNER:$GROUP" "$PERMS" "$SIZE"
    else
        # Directory doesn't exist — print a note
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""
echo "================================================================"
echo "  Security Note on Permissions"
echo "================================================================"
echo ""
echo "  In Linux, directory permissions control three things:"
echo "  r = read (list contents), w = write (create/delete files)"
echo "  x = execute (enter the directory / traverse)"
echo ""
echo "  The format  drwxr-xr-x  means:"
echo "    d       = it is a directory"
echo "    rwx     = owner can read, write, execute"
echo "    r-x     = group can read and execute, NOT write"
echo "    r-x     = others can read and execute, NOT write"
echo ""

# ============================================================
# Git-specific directory check
# Check if Git's config directory and common git paths exist
# ============================================================
echo "================================================================"
echo "  Git (Chosen Software) — Directory Audit"
echo "================================================================"
echo ""

# Common Git-related paths on a Linux system
GIT_PATHS=("/usr/bin/git" "/etc/gitconfig" "$HOME/.gitconfig" "/usr/share/doc/git" "/usr/lib/git-core")

for GPATH in "${GIT_PATHS[@]}"; do
    if [ -e "$GPATH" ]; then
        # Get permissions of the file or directory
        GPERMS=$(ls -ld "$GPATH" | awk '{print $1, $3, $4}')
        echo "  [EXISTS]  $GPATH"
        echo "            Permissions/Owner: $GPERMS"
    else
        echo "  [ABSENT]  $GPATH  (not found on this system)"
    fi
    echo ""
done

# ============================================================
# Bonus: Check which user Git runs as (important for security)
# ============================================================
echo "================================================================"
echo "  Who runs Git? (User/Permission context)"
echo "================================================================"
echo ""
echo "  Git runs as the CURRENT LOGGED-IN USER, not as root."
echo "  This is intentional — it follows the principle of"
echo "  least privilege: a process should have only the permissions"
echo "  it actually needs, nothing more."
echo ""
echo "  Current user: $(whoami)"
echo "  User ID     : $(id -u)"
echo "  Group ID    : $(id -g)"
echo "  All groups  : $(id -Gn)"
echo ""
echo "================================================================"
