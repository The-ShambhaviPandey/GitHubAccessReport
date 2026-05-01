#!/bin/bash

API_URL="https://api.github.com"

USERNAME="${GITHUB_USERNAME}"
TOKEN="${GITHUB_TOKEN}"

REPO_OWNER=$1
REPO_NAME=$2

#  HELPER: ARGUMENT CHECK 
check_args() {
  if [[ $# -ne 2 ]]; then
    echo "Usage: ./github_read_access.sh <repo_owner> <repo_name>"
    exit 1
  fi
}

#  PREREQUISITES 
check_prereqs() {
  if ! command -v curl &> /dev/null; then
    echo "curl not installed"
    exit 1
  fi

  if ! command -v jq &> /dev/null; then
    echo "jq not installed"
    exit 1
  fi

  if [[ -z "$USERNAME" || -z "$TOKEN" ]]; then
    echo "Set GITHUB_USERNAME and GITHUB_TOKEN"
    exit 1
  fi
}

#  FUNCTION 
github_api_get() {
    local endpoint="$1"
    local url="${API_URL}/${endpoint}"
    curl -s -u "${USERNAME}:${TOKEN}" "$url"
}

list_users_with_read_access() {
    local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"

    collaborators=$(github_api_get "$endpoint" | jq -r \
    '.[] | select(.permissions.pull == true) | .login')

    if [[ -z "$collaborators" ]]; then
        echo "No users with read access found."
    else
        echo "Users with read access:"
        echo "$collaborators"
    fi
}

#  MAIN 
check_args "$@"
check_prereqs

echo "Checking ${REPO_OWNER}/${REPO_NAME}..."
list_users_with_read_access