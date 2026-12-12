← none | [setup_cli.md](setup_cli.md) →

# Set Up Mac

## Choose an Editor

The **edit** alias calls the editor you pick below.

- **VS Code:** easiest for most people.
- **Vim:** for people who know it.

## A. Install the Tools

1. Install Homebrew.
2. Install Git, Python and dos2unix.
3. Install PowerShell.
4. Install your editor.
5. Install the Databricks CLI.
6. Install the AWS CLI.
7. Install PyYAML.

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install git python dos2unix
brew install --cask powershell

# The editor you picked.
brew install --cask visual-studio-code
brew install vim

brew tap databricks/tap
brew install databricks
brew install awscli
brew install pyyaml
```

## B. Set Up PowerShell

1. Start **pwsh**.
   - Run all procedures in **pwsh**, not zsh.
2. Clone the repo.
3. Append the profile template to your PowerShell profile.
4. In the profile, uncomment your editor's **edit** line.
5. Reload the profile.

```
pwsh
git clone YOUR_REPO_URL
cd YOUR_REPO
New-Item -ItemType Directory -Force (Split-Path $PROFILE)
Get-Content doc/templates/mac/profile.ps1 | Add-Content $PROFILE
open -t $PROFILE
. $PROFILE
```

## C. Copy the Settings

1. If you use VS Code, copy its settings template.
   > **Warning:** the copy overwrites your settings. If you have some, merge
   > them instead.
2. Append the AWS template to your AWS config.
3. In the config, fill in the **YOUR_** blanks.
4. End.

```
New-Item -ItemType Directory -Force "$HOME/Library/Application Support/Code/User"
cp doc/templates/vscode/settings.jsonc "$HOME/Library/Application Support/Code/User/settings.json"
New-Item -ItemType Directory -Force ~/.aws
Get-Content doc/templates/aws/config | Add-Content ~/.aws/config
edit ~/.aws/config
```

---

← none | [setup_cli.md](setup_cli.md) →
