# Diagrams

- [team_workflow.ps1](team_workflow.ps1): draws the team workflow, in Visio.
- [data_flows.ps1](data_flows.ps1): draws where each target's data comes from, in Visio.

## Details

[team_workflow.ps1](team_workflow.ps1): Draws the team workflow: dev, staging, prod and git. It needs Visio, so it runs on Windows. It saves **team-workflow.vsdx** in your Downloads folder, and opens it. For Word, give it a full path ending in **.svg** or **.png** and it saves a picture there too.

```
./doc/diagrams/team_workflow.ps1
```

[data_flows.ps1](data_flows.ps1): Draws where each target's data comes from: dev, staging while testing, staging reading prod, and prod. It needs Visio, so it runs on Windows. It saves **data-flows.vsdx** in your Downloads folder, and opens it. For Word, give it a full path ending in **.svg** or **.png** and it saves a picture there too.

```
./doc/diagrams/data_flows.ps1
```
