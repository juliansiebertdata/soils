#' Validate soil texture fractions
#'
#' Checks sand, silt, and clay fractions (percent) for plausibility and
#' returns a normalized triple that sums to 100 within tolerance.
#'
#' If one of sand/silt/clay is NA, it will be imputed as 100 - sum(other two).
#'
#' @param sand,silt,clay Numeric vectors with values in the range 0 to 100.
#' @param tol Allowed absolute tolerance for the 100% sum check. Default 0.5.
#' @return A data frame with columns sand, silt, clay normalized to sum to 100.
#' @examples
#' validate_texture(45, 35, 20)
#' validate_texture(NA, 35, 20)  # infers sand = 45
#' @export
validate_texture <- function(sand, silt, clay, tol = 0.5) {
  recycle_len <- max(length(sand), length(silt), length(clay))
  sand <- rep_len(sand, recycle_len)
  silt <- rep_len(silt, recycle_len)
  clay <- rep_len(clay, recycle_len)

  # Infer missing component if exactly one is NA
  na_counts <- is.na(sand) + is.na(silt) + is.na(clay)
  infer_one <- which(na_counts == 1)
  if (length(infer_one) > 0) {
    for (i in infer_one) {
      if (is.na(sand[i]) && !is.na(silt[i]) && !is.na(clay[i])) sand[i] <- 100 - (silt[i] + clay[i])
      if (is.na(silt[i]) && !is.na(sand[i]) && !is.na(clay[i])) silt[i] <- 100 - (sand[i] + clay[i])
      if (is.na(clay[i]) && !is.na(sand[i]) && !is.na(silt[i])) clay[i] <- 100 - (sand[i] + silt[i])
    }
  }

  # Basic checks
  for (v in list(sand = sand, silt = silt, clay = clay)) {
    if (any(v[[1]] < 0 | v[[1]] > 100, na.rm = TRUE)) stop("sand/silt/clay must be in [0, 100]")
  }

  # Normalize rows to sum to 100
  s <- sand + silt + clay
  # If all three known, allow small tolerance; otherwise normalize
  need_norm <- !is.na(s) & abs(s - 100) > tol
  sand[need_norm] <- sand[need_norm] / s[need_norm] * 100
  silt[need_norm] <- silt[need_norm] / s[need_norm] * 100
  clay[need_norm] <- clay[need_norm] / s[need_norm] * 100

  data.frame(sand = sand, silt = silt, clay = clay)
}
