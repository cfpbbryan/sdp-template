← [setup_pc.md](setup_pc.md) or [setup_mac.md](setup_mac.md) | [setup_genie.md](setup_genie.md) →

# Set Up Databricks CLI

Pick one way. You don't need both.

## Log In With Host

1. Log in to dev, staging and prod, each with its host.
   - Your browser opens each time.
2. Check each profile. It prints your user.
3. End.

```
databricks auth login --profile dev --host https://YOUR_DEV_HOST
databricks auth login --profile staging --host https://YOUR_STAGING_HOST
databricks auth login --profile prod --host https://YOUR_PROD_HOST
databricks current-user me --profile dev
databricks current-user me --profile staging
databricks current-user me --profile prod
```

## Start From Template

1. Copy the Databricks template to your config (overwrites).
2. In the config, fill in the **YOUR_** blanks.
3. Log in to each profile.
   - Your browser opens each time.
4. Check each profile. It prints your user.
5. End.

```
cat doc/templates/databricks/databrickscfg > ~/.databrickscfg
edit ~/.databrickscfg
databricks auth login --profile dev
databricks auth login --profile staging
databricks auth login --profile prod
databricks current-user me --profile dev
databricks current-user me --profile staging
databricks current-user me --profile prod
```

---

← [setup_pc.md](setup_pc.md) or [setup_mac.md](setup_mac.md) | [setup_genie.md](setup_genie.md) →
