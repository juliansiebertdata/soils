#' Unit helpers for soil data
#'
#' Convert between percentage (%) and g/kg for soil composition values.
#'
#' @param x Numeric vector of values.
#' @return Numeric vector of converted values.
#' @examples
#' pct_to_gkg(12.5)
#' gkg_to_pct(125)
#' @export
pct_to_gkg <- function(x) {
  stopifnot(is.numeric(x))
  x * 10
}

#' @rdname pct_to_gkg
#' @export
gkg_to_pct <- function(x) {
  stopifnot(is.numeric(x))
  x / 10
}
