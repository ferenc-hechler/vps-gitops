#!/bin/sh
# Wrapper for git-http-backend to support auto-creation of repositories

# Ensure we have the necessary variables
: "${GIT_PROJECT_ROOT:?GIT_PROJECT_ROOT must be set}"
: "${PATH_INFO:?PATH_INFO must be set}"

# Extract the repository name from PATH_INFO.
# PATH_INFO is expected to be something like /repo.git/info/refs
# We take the second field when splitting by /
REPO_NAME=$(echo "$PATH_INFO" | cut -d'/' -f2)

if [ -z "$REPO_NAME" ]; then
    echo "Error: Could not determine repository name from PATH_INFO: $PATH_INFO" >&2
    exit 1
fi

FULL_REPO_PATH="$GIT_PROJECT_ROOT/$REPO_NAME"

# If the repository directory does not exist, create it.
if [ ! -d "$FULL_REPO_PATH" ]; then
    echo "Repository $REPO_NAME not found. Creating it..." >&2
    mkdir -p "$FULL_REPO_PATH"
    git init --bare "$FULL_REPO_PATH" >&2
    # Ensure the web user owns the new repository
    chown -R www-data:www-data "$FULL_REPO_PATH" >&2
fi

# Execute the real git-http-backend
exec /usr/lib/git-core/git-http-backend "$@"