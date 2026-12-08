# sdp-template

Loads files into Databricks delta tables with **sdp-meta pipelines** (by
Databricks Labs). One repo holds one dataset.

Heavy process can leave nobody who knows a system well. The repo's rule
is to keep things small, simple, and distributed: one person can read all
of it. Too much centralized process causes friction and lockout; new things
stop getting built.

A rule that mostly says no leaves nobody wanting to work with it. The
procedures are plain steps. The templates are copy and fill. A new person
can follow them without asking anyone. If a step needs its author to
explain it, that step is a bug. Documentation bugs are as important as
code bugs.

Each dataset gets its own catalog. The team that owns the data owns the
catalog: its tables, its jobs, its grants, its code. No central team stands
in the middle, so the friction of dealing with one goes away.

See: [doc/README.md](doc/README.md).
