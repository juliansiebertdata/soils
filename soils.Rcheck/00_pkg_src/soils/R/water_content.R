#' Water content conversions
#'
#' Convert between gravimetric water content (g/g) and volumetric water
#' content (m3/m3) using bulk density.
#'
#' @param wg Gravimetric water content (g water per g dry soil).
#' @param bulk_density Bulk density of soil in g/cm^3.
#' @return Numeric vector of volumetric water content (m3/m3).
#' @examples
#' grav_to_vol(0.20, 1.3)
#' @export
grav_to_vol <- function(wg, bulk_density) {
  stopifnot(is.numeric(wg), is.numeric(bulk_density))
  if (any(bulk_density <= 0, na.rm = TRUE)) stop("bulk_density must be > 0")
  wg * bulk_density
}

#' Convert volumetric to gravimetric water content
#'
#' @param wv Volumetric water content (m3/m3).
#' @inheritParams grav_to_vol
#' @return Numeric vector of gravimetric water content (g/g).
#' @examples
#' vol_to_grav(0.26, 1.3)
#' @export
vol_to_grav <- function(wv, bulk_density) {
  stopifnot(is.numeric(wv), is.numeric(bulk_density))
  if (any(bulk_density <= 0, na.rm = TRUE)) stop("bulk_density must be > 0")
  wv / bulk_density
}
