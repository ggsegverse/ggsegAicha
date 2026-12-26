library(ggseg.extra)
library(ggseg.formats)

Sys.setenv(FREESURFER_HOME = "/Applications/freesurfer/7.4.1")

annot_files <- file.path(
  here::here("data-raw", "fsaverage5"),
  c("lh.aicha.annot", "rh.aicha.annot")
)

aicha <- create_cortical_from_annotation(
  input_annot = annot_files,
  atlas_name = "aicha",
  output_dir = "data-raw",
  skip_existing = TRUE,
  cleanup = FALSE
) |>
  atlas_region_contextual("unknown|Unknown", "label") |>
  atlas_polish(keep = 0.4, pattern = context_pattern) |>
  atlas_polish(keep = 0.1, exclude = context_pattern)

print(aicha)
plot(aicha)

.aicha <- aicha
# make_subcortical.R adds `.aicha_sub` to the same file, so merge rather
# than overwrite.
sysdata_path <- here::here("R", "sysdata.rda")
sysdata_env <- new.env(parent = emptyenv())
if (file.exists(sysdata_path)) {
  load(sysdata_path, envir = sysdata_env)
}
sysdata_env$.aicha <- .aicha
save(
  list = ls(sysdata_env, all.names = TRUE),
  envir = sysdata_env,
  file = sysdata_path,
  compress = "xz"
)
