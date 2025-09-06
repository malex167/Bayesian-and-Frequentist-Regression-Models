#' logisitc
#'
#' @param formula formula for analysis
#' @param data data frame
#' @param burn burnin value
#' @param iter numsavedsteps
#'
#' @return
#' @export
#'
#' @examples
#' \dontrun{mylogistic(formula = y ~ x, data = df, burn = 1000, iter = 15000)}
mylogistic <- function(formula, data, burn = 1000, iter = 15000){
  myData <<- data
  yName <<- as.character(lhs(formula)) ; xName <<- as.character(rhs.vars(formula))
  fileNameRoot <<- "mylogistic-function-"
  numSavedSteps <<- iter ; thinSteps <<- 2
  burn <<- burn
  graphFileType <<- "eps"

  source(system.file("jags/JAGSUTILITIES/DBDA2E-utilities.R", package = "PROJECTAFORCEDSA5403"),local = TRUE)
  source(system.file("jags/PROJECT/Jags-Ydich-XmetMulti-MlogisticRobust-Example.R", package = "PROJECTAFORCEDSA5403"), local = TRUE)
}
