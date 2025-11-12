# soils

Tools for Soil Data in Agricultural Research.

## Installation

Install the development version from GitHub:

```r
# install.packages("remotes")
remotes::install_github("juliansiebertdata/soils")
```

## Example

```r
library(soils)

# Convert gravimetric (g/g) to volumetric (m3/m3) water content
# given bulk density (g/cm^3)
theta_v <- grav_to_vol(wg = 0.20, bulk_density = 1.3)

# Compute porosity from bulk density
phi <- porosity(bulk_density = 1.3)  # assumes particle density 2.65 g/cm^3

# Validate texture fractions (sand/silt/clay must sum to ~100)
validate_texture(sand = 45, silt = 35, clay = 20)
```

## Contact

- Author/Maintainer: Julian Siebert
- GitHub: https://github.com/juliansiebertdata
- Issues: https://github.com/juliansiebertdata/soils/issues

## License

MIT License. See `LICENSE` and `LICENSE.md`.
