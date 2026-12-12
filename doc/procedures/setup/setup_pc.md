← none | [setup_cli.md](setup_cli.md) →

# Set Up PC

## Choose an Editor

The **edit** alias calls the editor you pick below.

- **VS Code:** easiest for most people.
- **Notepad:** nothing to install.
- **Vim:** for people who know it.

## A. Install the Tools

1. Install Git and Python.
2. Install scoop.
3. Add scoop extras bucket.
4. Install PowerShell, WezTerm and posh-git.
5. Install your editor.
6. Install the GNU tools and dos2unix.
7. Install the Databricks CLI.
8. Install the AWS CLI.
9. Install PyYAML.

```
winget install Git.Git Python.Python.3.13
irm get.scoop.sh | iex
scoop bucket add extras
scoop install pwsh wezterm posh-git

# The editor you picked.
scoop install vscode
scoop install vim

scoop install grep sed gawk uutils-coreutils dos2unix
winget install Databricks.DatabricksCLI
winget install Amazon.AWSCLI
py -m pip install pyyaml
```

## B. Set Up PowerShell

1. Open the new PowerShell (pwsh).
   - Run all procedures in **pwsh**, not Command Prompt or Windows PowerShell 5.1.
2. Clone the repo.
3. Append the profile template to your PowerShell profile.
4. In the profile, uncomment your editor's **edit** line.
5. Reload the profile.

```
pwsh
git clone YOUR_REPO_URL
cd YOUR_REPO
mkdir (Split-Path $PROFILE)
cat doc/templates/pc/profile.ps1 >> $PROFILE
notepad $PROFILE
. $PROFILE
```

## C. Copy the Settings

1. Copy the WezTerm template to your home folder.
2. If you use VS Code, copy its settings template.
   > **Warning:** the copy overwrites your settings. If you have some, merge
   > them instead.
3. Append the AWS template to your AWS config.
4. In the config, fill in the **YOUR_** blanks.
5. End.

```
cp doc/templates/pc/wezterm.lua ~/.wezterm.lua
cp doc/templates/vscode/settings.jsonc $env:APPDATA/Code/User/settings.json
mkdir ~/.aws
cat doc/templates/aws/config >> ~/.aws/config
edit ~/.aws/config
```

---

← none | [setup_cli.md](setup_cli.md) →
