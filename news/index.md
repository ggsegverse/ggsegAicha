# Changelog

## ggsegAicha 3.0.1

- The package describes itself as part of the ggsegverse

## ggsegAicha 3.0.0

- `aicha` and `aicha_sub` are rebuilt with the current ggseg.extra
  pipeline as S7 `ggseg_atlas` objects; `region` follows the
  label/region/display contract and `display` keeps the source spelling.
  The cortical geometry is polished (simplified and smoothed), which
  makes the package markedly smaller. The subcortical source volume is
  right-handed and the shipped `aicha_sub` was mirrored left/right; the
  build now reorients it with `ggseg.extra::reorient_volume()` before
  registration, and both the 2D views and the 3D meshes place each
  hemisphere on its correct side. Requires ggseg.formats \>= 0.0.4.9073.
