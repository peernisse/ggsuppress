#' Internal ggproto object for suppression
#' @keywords internal
#' @export
StatSuppress <- ggplot2::ggproto("StatSuppress", ggplot2::Stat,
  
  required_aes = c("x"), 
  # Added "label" so ggplot2 passes it through to compute_group
  optional_aes = c("y", "threshold", "proxy", "label"), 
  
  compute_group = function(data, scales, threshold = 11, proxy_value = 0, 
                           suppress_na = FALSE, suppressed_label = NULL) {
    
    if (is.null(data$y)) {
      stop("geom_suppress requires the 'y' aesthetic.")
    }
    
    active_threshold <- if (!is.null(data$threshold)) data$threshold else threshold
    active_proxy <- if (!is.null(data$proxy)) data$proxy else proxy_value
    
    is_na_y <- is.na(data$y)
    
    is_below_threshold <- !is_na_y & !is.na(active_threshold) & (data$y < active_threshold)
    is_suppressed_na <- is_na_y & suppress_na
    
    data$is_suppressed <- is_below_threshold | is_suppressed_na
    
    # Shift y to the proxy value
    data$y <- ifelse(data$is_suppressed, active_proxy, data$y)
    
    # Mask the label text if a label aesthetic and suppressed_label are provided
    if (!is.null(data$label) && !is.null(suppressed_label)) {
      data$label <- ifelse(
        data$is_suppressed, 
        as.character(suppressed_label), 
        as.character(data$label)
      )
    }
    
    return(data)
  }
)