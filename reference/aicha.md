# AICHA Atlas (Atlas of Intrinsic Connectivity of Homotopic Areas)

Brain atlas for the AICHA cortical parcellation with 342 regions. The
original volumetric atlas in MNI space was projected to fsaverage using
the CBIG lab's registration fusion. Contains both 2D polygon geometry
for
[`ggseg::geom_brain()`](https://ggsegverse.github.io/ggseg/reference/ggbrain.html)
and 3D vertex indices for
[`ggseg3d::ggseg3d()`](https://ggsegverse.github.io/ggseg3d/reference/ggseg3d.html).

## Usage

``` r
aicha()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cortical).

## References

Joliot M, Jobard G, Naveau M, Delcroix N, Petit L, Zago L, ... &
Tzourio-Mazoyer N (2015). AICHA: An atlas of intrinsic connectivity of
homotopic areas. *Journal of Neuroscience Methods*, 254, 46-59.
[doi:10.1016/j.jneumeth.2015.07.013](https://doi.org/10.1016/j.jneumeth.2015.07.013)

## See also

Other ggseg_atlases:
[`aicha_sub()`](https://ggsegverse.github.io/ggsegAicha/reference/aicha_sub.md)

## Examples

``` r
aicha()
#> 
#> ── aicha ggseg atlas ───────────────────────────────────────────────────────────
#> Type: cortical
#> Regions: 172
#> Hemispheres: left, right
#> Views: inferior, lateral, medial, superior
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi          region                label         display
#> 1  left g frontal sup 1 lh_G_Frontal_Sup-1-L G_Frontal_Sup-1
#> 2  left g frontal sup 2 lh_G_Frontal_Sup-2-L G_Frontal_Sup-2
#> 3  left g frontal sup 3 lh_G_Frontal_Sup-3-L G_Frontal_Sup-3
#> 4  left s sup frontal 1 lh_S_Sup_Frontal-1-L S_Sup_Frontal-1
#> 5  left s sup frontal 2 lh_S_Sup_Frontal-2-L S_Sup_Frontal-2
#> 6  left s sup frontal 3 lh_S_Sup_Frontal-3-L S_Sup_Frontal-3
#> 7  left s sup frontal 4 lh_S_Sup_Frontal-4-L S_Sup_Frontal-4
#> 8  left s sup frontal 5 lh_S_Sup_Frontal-5-L S_Sup_Frontal-5
#> 9  left s sup frontal 6 lh_S_Sup_Frontal-6-L S_Sup_Frontal-6
#> 10 left g frontal mid 1 lh_G_Frontal_Mid-1-L G_Frontal_Mid-1
#> ... with 333 more rows
if (FALSE) plot(aicha()) # \dontrun{}
```
