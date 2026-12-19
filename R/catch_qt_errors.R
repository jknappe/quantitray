#' Catch input errors before using lookup tables
#'
#' This function catches input errors for the \code{quantify_} family of
#' functions.
#' This function is an internal function for the package \pkg{quantitray}.
#'
#' @param large Number of positve large wells (required for all methods).
#' @param small Number of positve small wells (required for method
#' \code{qt-2000} and \code{qt-legio}).
#' @param method Defines which QuantiTray method was used:
#'   \itemize{
#'     \item \code{qt} for QuantiTray method with 51 wells.
#'     \item \code{qt-2000} for QuantiTray/2000 method with 97 wells.
#'     \item \code{qt-legio} for QuantiTray/Legiolert method with 96 wells.
#'   }
#'
#' @return Error if any input erro is detected; nothing if not.
#'
#' @author
#'   Jan Knappe, \email{jan.knappe@@gmail.com}
#'
#' @export
#'

catch_qt_errors <- function(large, small, method) {
  #
  # Function
  # ~~~~~~~~~~~~~~~~
  #
  # Missing argument 'large'
  if (missing(large)) {
    stop("Argument 'large' must be provided.")
  }
  #
  # Missing argument 'method'
  if (missing(method)) {
    stop("Argument 'method' must be provided.")
  }
  #
  # Valid argument 'method'
  if (length(method) != 1 || is.na(method) || !method %in% c("qt", "qt-2000", "qt-legio")) {
    stop("Argument 'method' must be either: 'qt', 'qt-2000', 'qt-legio'.")
  }
  #
  # Missing argument 'small'
  small_missing <- missing(small)
  if (small_missing) {
    small <- -999 # dummy value for small in 'qt'
    if (method %in% c("qt-2000", "qt-legio")) {
      stop("Argument 'small' must be provided.")
    }
  }
  #
  # Argument 'large' must be integer
  if (!is.numeric(large)) {
    stop("Argument 'large' must be integer.")
  }
  if (any(!is.finite(large) & !is.na(large)) || any(large != as.integer(large), na.rm = TRUE)) {
    stop("Argument 'large' must be integer.")
  }
  #
  # Valid method-specific numerical value of argument 'large'
  if (any(large < 0, na.rm = TRUE)) {
    stop("Argument 'large' must be non-negative.")
  } else if (method == "qt" && any(large > 51, na.rm = TRUE)) {
    stop("Argument 'large' must be 51 or lower for method 'qt'.")
  } else if (method == "qt-2000" && any(large > 49, na.rm = TRUE)) {
    stop("Argument 'large' must be 49 or lower for method 'qt-2000'.")
  } else if (method == "qt-legio" && any(large > 6, na.rm = TRUE)) {
    stop("Argument 'large' must be 6 or lower for method 'qt-legio'.")
  }
  #
  # Valid method-specific numerical value of argument 'small'
  if (!small_missing) {
    if (method == "qt") {
      if (any(small != -999, na.rm = TRUE)) {
        warning("Argument 'small' is ignored in method 'qt'.")
      }
    } else {
      if (!is.numeric(small)) {
        stop("Argument 'small' must be integer.")
      }
      if (any(!is.finite(small) & !is.na(small)) || any(small != as.integer(small), na.rm = TRUE)) {
        stop("Argument 'small' must be integer.")
      }
      if (any(small < 0, na.rm = TRUE)) {
        stop("Argument 'small' must be non-negative.")
      } else if (method == "qt-2000" && any(small > 48, na.rm = TRUE)) {
        stop("Argument 'small' must be 48 or lower for method 'qt-2000'.")
      } else if (method == "qt-legio" && any(small > 90, na.rm = TRUE)) {
        stop("Argument 'small' must be 90 or lower for method 'qt-legio'.")
      }
    }
  }
  #
}
#~~~~~~~~
