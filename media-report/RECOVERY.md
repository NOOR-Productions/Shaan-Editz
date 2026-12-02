# Recovery

Original main: `d11c9106aa7205613bce7370fe3850270ef16c00`.
Local untracked-work checkpoint: stash `824ec5b88b927d2c92e08884ed7d1e59beca7857` (retained, already reapplied). The ZIP remains untracked.
Complete pre-change repository and original media: `/home/abdus/Shaan_Portfolio-backups/pre-v2-20261129/repository`.
Portable Git backup: `/home/abdus/Shaan_Portfolio-backups/pre-v2-20261129/original.bundle`.
Original media hashes verified against the external backup before processing.

Recover the original in a separate directory with `git clone /home/abdus/Shaan_Portfolio-backups/pre-v2-20261129/original.bundle /path/to/recovered`, then check out the original commit. The external repository copy also contains the untracked ZIP. Do not reset the working optimization branch to review the original.
Stage commits can be individually reverted on this branch. Nothing has been pushed or deployed.

Local stage checkpoints:

- `1dbec1a`: source inventory and recovery instructions.
- `1aede82`: initial portfolio and WebP integration.
- `186e606`: finalized, validated media assets.
- The subsequent final checkpoint contains pagination loading fixes, browser verification and the complete report.

Integration and media commits depend on one another; use `main` or the external backup for a complete original version.
