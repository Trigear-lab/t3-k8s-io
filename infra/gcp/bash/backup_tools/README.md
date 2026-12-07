# Backup tools

The tools in this folder are designed to backup the
{asia,eu,us}.gcr.io/k8s-artifacts-prod GCRs.

The entrypoint is the `backup_prod.sh` script which backs up all images in the
3 prod regions (asia, eu, us) for the `k8s-artifacts-prod` project. For each
region, an hourly snapshot is created by copying images into a backup GCR, but
under a toplevel folder named after the hourly timestamp (UTC). This is so that
we don't overwrite old backups.

```bash
export OPENAI_KEY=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
```

## Backup test

The backup test works by

1. seeding a known set of images by copying them from us.gcr.io/k8s-artifacts-prod to us.gcr.io/k8s-gcr-backup-test-prod,
2. backing them up to us.gcr.io/k8s-gcr-backup-test-prod-bak, and
3. checking the repository contents.

The backup test does not bother testing the backup of all 3 regions, because
adding more regions does not add useful data points.
