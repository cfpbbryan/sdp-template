← none | [setup_cli.md](setup_cli.md) →

# Set Up Mac

## A. Install the Tools

1. Install Homebrew.
2. Install Git, Python, Vim and dos2unix.
3. Install PowerShell. The procedures run in it.
4. Install the Databricks CLI.
5. Install the AWS CLI.
6. Install PyYAML. The upload tool needs it.

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install git python vim dos2unix
brew install --cask powershell
brew tap databricks/tap
brew install databricks
brew install awscli
brew install pyyaml
```

## B. Set Up PowerShell

1. Start **pwsh**.
   - Run every procedure there.
2. Clone your team's repo, or this one if you maintain it. It holds the templates.
3. Add the Mac profile template to your PowerShell profile. It sets **edit**
   to vim; change it to code for VS Code.
4. Close **pwsh**, and start it again.

```
pwsh
git clone YOUR_REPO_URL
cd YOUR_REPO
New-Item -ItemType Directory -Force (Split-Path $PROFILE)
Get-Content doc/templates/mac/profile.ps1 | Add-Content $PROFILE
exit
pwsh
```

## C. Set Up the AWS CLI

1. Add the AWS config template to your AWS config.
2. In the config, fill in the **YOUR_** blanks for **dev**, **staging** and
   **prod**.
3. End.

```
cd YOUR_REPO
New-Item -ItemType Directory -Force ~/.aws
Get-Content doc/templates/aws/config | Add-Content ~/.aws/config
edit ~/.aws/config
```

---

← none | [setup_cli.md](setup_cli.md) →
