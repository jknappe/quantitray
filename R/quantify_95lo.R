#' Convert IDEXX QuantiTray results to lower 95 \% confidence interval
#'
#' This function converts counts of positive wells (large and small) into lower
#' 95 \% confidence interval values in units of MPN/100ml for IDEXX
#' QuantiTray and QuantiTray/2000 trays.
#'
#' @param large Number of positve large wells (required for all methods).
#' @param small Number of positve small wells (required for method
#' \code{qt-2000}).
#' @param method Defines which QuantiTray method was used:
#'   \itemize{
#'     \item \code{qt} for QuantiTray method with 51 wells.
#'     \item \code{qt-2000} for QuantiTray/2000 method with 97 wells.
#'   }
#'
#' @return Numerical value: lower 95 \% confidence interval of MPN/100ml in
#'   sample.
#'
#' @references
#'   \url{https://www.idexx.com/en/water/resources/mpn-generator/}
#'
#' @author
#'   Jan Knappe, \email{jan.knappe@@gmail.com}
#'
#' @importFrom magrittr %>%
#' @importFrom dplyr select
#' @importFrom rlang .data
#'
#' @export
#'
#' @examples
#' quantify_95lo(large = 42, method = "qt")
#' quantify_95lo(large = 42, small = 42, method = "qt-2000")
#'

quantify_95lo <- function(large, small, method) {
  #
  # Error handling
  # ~~~~~~~~~~~~~~~~
  #
  if (!missing(method) && identical(method, "qt-legio")) {
    stop("Lower 95% confidence intervals are not available for method 'qt-legio'.")
  }
  catch_qt_errors(large, small, method)
  #
  # set 'small' to dummy value if not provided (for method 'qt')
  if (method %in% "qt") {
    small <- "dummy"
  }
  #
  # Function
  # ~~~~~~~~~~~~~~~~
  #
  result <-
    load_qt_lookuptable(large, small, method) %>%
    select(.data$MPN_95lo) %>%
    as.list()
  #
  result[[1]]
}
#~~~~~~~~
