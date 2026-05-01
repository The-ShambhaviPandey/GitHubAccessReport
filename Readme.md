# GitHub Read Access Script

## Overview

Lists users who have read (pull) access to a given GitHub repository.

---

## Prerequisites

- `curl` and `jq` installed
- GitHub credentials set:

```
export GITHUB_USERNAME="your_username"
export GITHUB_TOKEN="your_token"
```

---

## Usage

```
chmod +x githubaccess.sh
./githubaccess.sh <repo_owner> <repo_name>
```

---

## Example

```
./githubaccess.sh octocat Hello-World
```

---

## Notes

- Uses GitHub API
- Requires valid token with repo access
- Output shows usernames with read permissions only
