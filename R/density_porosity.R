#' Bulk density and porosity helpers
#'
#' Compute bulk density from a core sample and porosity
#' from bulk density.
#'
#' @param mass_dry Dry mass of soil (g).
#' @param mass_core Empty core mass (g).
#' @param volume_core Core volume (cm^3).
#' @param bulk_density Bulk density of soil (g/cm^3).
#' @param particle_density Particle density (g/cm^3). Default 2.65.
#' @return For `bulk_density_core`, bulk density (g/cm^3). For `porosity`, porosity (m3/m3).
#' @examples
#' bulk_density_core(mass_dry = 150.2, mass_core = 95.0, volume_core = 100)
#' porosity(bulk_density = 1.3)
#' @export
bulk_density_core <- function(mass_dry, mass_core, volume_core) {
  stopifnot(is.numeric(mass_dry), is.numeric(mass_core), is.numeric(volume_core))
  if (any(volume_core <= 0, na.rm = TRUE)) stop("volume_core must be > 0")
  (mass_dry) / volume_core
}

#' @rdname bulk_density_core
#' @export
porosity <- function(bulk_density, particle_density = 2.65) {
  stopifnot(is.numeric(bulk_density), is.numeric(particle_density))
  if (any(particle_density <= 0, na.rm = TRUE)) stop("particle_density must be > 0")
  if (any(bulk_density <= 0, na.rm = TRUE)) stop("bulk_density must be > 0")
  1 - (bulk_density / particle_density)
}
