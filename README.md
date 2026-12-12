# sdp-template

Loads files into Databricks delta tables with **sdp-meta pipelines** (by
Databricks Labs). One repo holds one dataset.

Heavy process can leave nobody who knows a system well. The repo's rule
is to keep things small, simple, and distributed: one person can read all
of it. Too much centralized process causes friction and lockout; new things
stop getting built.

Procedures and templates are intended to be easy to use. If a step needs its
author to explain it, that step is a bug. A documentation error is a serious
bug, treated like any other serious bug.

Each dataset gets its own catalog. The team that owns the data owns the
catalog: its tables, its jobs, its grants, its code. No central team stands
in the middle, so the friction of dealing with one goes away.

See: [doc/README.md](doc/README.md).
