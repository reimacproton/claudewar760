# YurOTS Setup Guide

## Resolving Git Credential Prompts

The issue "git clone fails because of credential prompts" can be resolved by configuring git to use your GitHub Personal Access Token (PAT).

### Quick Fix

Run these commands in your terminal before cloning vcpkg:

```bash
# 1. Set your GitHub Personal Access Token
export GITHUB_TOKEN=ghp_your_actual_token_here

# 2. Configure git credential helper
git config --global credential.helper "cache --timeout=3600"

# 3. Configure git to use HTTPS instead of SSH with token auth
git config --global url."https://${GITHUB_TOKEN}:@github.com/".insteadOf "git@github.com:"
```

### For PowerShell

```powershell
# 1. Set the token
$env:GITHUB_TOKEN = "ghp_your_actual_token_here"

# 2. Configure git
git config --global credential.helper "cache --timeout=3600"
git config --global url."https://$($env:GITHUB_TOKEN)@github.com/".insteadOf "git@github.com:"
```

### What This Does

1. **credential.helper cache**: Stores your credentials in memory for 1 hour (3600 seconds)
2. **insteadOf**: Rewrites any `git@github.com:` URL to `https://github.com/`
3. **Token in URL**: Embeds the token in the HTTPS URL so authentication is automatic

### Testing the Setup

After configuring, test with:

```bash
git ls-remote https://github.com/microsoft/vcpkg.git
```

This should work without any prompts.

### Alternative: Use the vcpkg-configuration.json

YurOTS includes `vcpkg-configuration.json` which uses git-based registry:

```json
{
  "default-registry": {
    "kind": "git",
    "repository": "https://github.com/microsoft/vcpkg",
    "baseline": "2024.01.15"
  }
}
```

Make sure the credential configuration above is set before running vcpkg commands.