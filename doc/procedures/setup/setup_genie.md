← [setup_cli.md](setup_cli.md) | none →

# Set Up Genie

A skill tells Genie to read **AGENTS.md**, then the procedure for the task.

> **Warning:** experimental, and not very successful yet.

## With GUI

1. Clone the repo as a Git folder: **Workspace** → **Create** → **Git folder**.
2. Open Genie → **⋮** → **Customizations** → **Skills**.
3. If there is no skills folder, click the button to create one.
4. In the Git folder, open **doc** → **templates** → **genie**.
5. On **sdp-template**, click **⋮** → **Clone** into **.assistant/skills**.
   - **.assistant** is in your home folder.
   - Keep the name **sdp-template**.
6. In **Skills**, check that **sdp-template** shows, switched on.
   - If it doesn't, refresh the page.
7. Click the skill → **Try in new chat**.
8. Answer Genie's forms, and click **Submit All**.
9. End.

When the skill changes in the repo, clone it again.

## With CLI

This does steps 2–5 from your computer. Then go to step 6.

```
$me = (databricks current-user me -p YOUR_TARGET -o json | ConvertFrom-Json).userName
databricks workspace import-dir doc/templates/genie/sdp-template /Workspace/Users/$me/.assistant/skills/sdp-template -p YOUR_TARGET --overwrite
```

---

← [setup_cli.md](setup_cli.md) | none →
