# TODO

## Package

- No `NEWS.md`. The version is still 0.0.0.9000.
- 1 of the 24 help pages has its examples in `\dontrun{}`: `validate_item_bank_against_mirt`,
  because it needs a fitted mirt model.
- pkgdown does not delete the pages of removed topics. After you rebuild the site, check and delete
  the old pages in `docs/reference/`, as `.html` and `.md` (18 files): `Ii_rsm`, `Pi_rsm`,
  `density_function`, `eap_est_rsm`, `eap_se_rsm`, `ipip50`, `likelihood_rsm`, `next_item_rsm` and
  `typst_command`.
