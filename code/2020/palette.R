#' Color palette for K-12 Education
#'
#' Color palette for K-12 Education
#'
#'
k12edu_palette <- c(
  `green10`   = "#c3e3d4",
  `blue10` = "#afdbf6",
  `orange40` = "#e96c3e",
  `red40` = "#df5040",
  `green50`  = "#69a89d",
  `blue60`   = "#3259a8",
  `purple80` = "#631c48",
  `green80`   = "#355759",
  `blue80` = "#14256b",
  `red80` = "#6f1a13"
)

#' Extract k12edu colors as hex codes
#'
#' @name k12edu_colors
#' @param ... Character names of k12edu_palette
#'
#' @export
k12edu_colors <- function(...) {
  cols <- c(...)
  
  if (is.null(cols)) {
    return(k12edu_palette)
  }
  
  k12edu_palette[cols]
}

k12edu_colors()

k12edu_palettes <- list(
  `short` = k12edu_colors("blue60", "orange40"),
  `main` = k12edu_colors("green50", "red80", "blue60", "orange40", "purple80")
)

#' Interpolate a k12edu color palette
#'
#' @name k12edu_pal
#'
#' @param palette Character name of palette in k12edu_palettes
#' @param reverse Boolean indicating whether the palette should be reversed
#' @param ... Additional arguments to pass to colorRampPalette()
#'
k12edu_pal <- function(palette = "main", reverse = FALSE, ...) {
  pal <- k12edu_palettes[[palette]]
  
  if (reverse) pal <- rev(pal)
  
  grDevices::colorRampPalette(pal, ...)
}

#' Color scale constructor for k12edu colors
#'
#' @name scale_color_k12edu
#'
#'
#' @param palette Character name of palette in k12edu_palettes
#' @param discrete Boolean indicating whether color aesthetic is discrete or not
#' @param reverse Boolean indicating whether the palette should be reversed
#' @param ... Additional arguments passed to discrete_scale() or
#'            scale_color_gradientn(), used respectively when discrete is TRUE or FALSE
#'
#' @export
scale_color_k12edu <- function(palette = "main", discrete = TRUE, reverse = FALSE, ...) {
  pal <- k12edu_pal(palette = palette, reverse = reverse)
  
  if (discrete) {
    ggplot2::discrete_scale("colour", paste0("k12edu_", palette), palette = pal, ...)
  } else {
    ggplot2::scale_color_gradientn(colours = pal(256), ...)
  }
}

#' Fill scale constructor for k12edu colors
#'
#' @name scale_fill_k12edu
#'
#'
#' @param palette Character name of palette in k12edu_palettes
#' @param discrete Boolean indicating whether color aesthetic is discrete or not
#' @param reverse Boolean indicating whether the palette should be reversed
#' @param ... Additional arguments passed to discrete_scale() or
#'            scale_fill_gradientn(), used respectively when discrete is TRUE or FALSE
#'
#' @export
scale_fill_k12edu <- function(palette = "main", discrete = TRUE, reverse = FALSE, ...) {
  pal <- k12edu_pal(palette = palette, reverse = reverse)
  
  if (discrete) {
    ggplot2::discrete_scale("fill", paste0("k12edu_", palette), palette = pal, ...)
  } else {
    ggplot2::scale_fill_gradientn(colours = pal(256), ...)
  }
}