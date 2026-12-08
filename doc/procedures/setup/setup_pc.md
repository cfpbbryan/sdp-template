← none | [setup_cli.md](setup_cli.md) →

# Set Up PC

## Choose an Editor

The procedures open files with **edit**. Your profile decides which editor
that is. Pick one:

- **VS Code:** the easiest for most people. Installs with scoop.
- **Notepad:** already on Windows. Nothing to install.
- **Vim:** for people who know it. Installs with scoop.

## A. Install the Tools

1. Install Git and Python.
2. Install scoop.
3. Add scoop extras bucket.
4. Install PowerShell, WezTerm and posh-git.
5. Install your editor, unless it's Notepad.
6. Install the GNU tools and dos2unix.
7. Install the Databricks CLI.
8. Install the AWS CLI.
9. Install PyYAML. The upload tool needs it.

```
winget install Git.Git Python.Python.3.13
irm get.scoop.sh | iex
scoop bucket add extras
scoop install pwsh wezterm posh-git

# Install only the editor you use
scoop install vscode
scoop install vim

scoop install grep sed gawk uutils-coreutils dos2unix
winget install Databricks.DatabricksCLI
winget install Amazon.AWSCLI
py -m pip install pyyaml
```

## B. Set Up PowerShell

1. Open the new PowerShell (pwsh).
2. Clone your team's repo, or this one if you maintain it. It holds the templates.
3. Add the profile template to your PowerShell profile.
4. In the profile, uncomment the **edit** line for your editor, and leave
   the others commented. Then reload the profile.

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

1. Copy the WezTerm template to your home folder, unless you have one.
2. Copy the VS Code settings template, if you use VS Code. Warning: the
   copy overwrites your settings. If you have settings already, add the
   template's lines to yours instead.
3. Add the AWS config template to your AWS config.
4. In the config, fill in the **YOUR_** blanks for **dev**, **staging** and
   **prod**.
5. End.

```
cp doc/templates/pc/wezterm.lua ~/.wezterm.lua
cp doc/templates/pc/vscode_settings.jsonc $env:APPDATA/Code/User/settings.json
mkdir ~/.aws
cat doc/templates/aws/config >> ~/.aws/config
edit ~/.aws/config
```

---

← none | [setup_cli.md](setup_cli.md) →
