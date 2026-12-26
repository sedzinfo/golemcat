##########################################################################################
# RATING SCALE MODEL: response probabilities, information, item selection and EAP
# estimation. Each function returns the same result as its catR counterpart
# (catR::Pi, Ii, nextItem, eapEst, eapSem with model = "RSM").
##########################################################################################
#' @title Compute the normal density
#' @description Computes the density of the normal distribution, used as the prior of the
#'   EAP estimate.
#' @details With mean \eqn{\mu} and standard deviation \eqn{\sigma},
#'   \deqn{f(x) = \frac{1}{\sigma \sqrt{2 \pi}} \exp\left(-\frac{(x - \mu)^2}{2 \sigma^2}\right)}
#'   It returns the same result as \code{stats::dnorm()}.
#' @param x numeric vector of values at which the density is evaluated
#' @param mean mean of the distribution
#' @param sd standard deviation of the distribution
#' @return numeric vector of densities
#' @family rating scale model
#' @export
#' @examples
#' v <- seq(from = -3, to = 3, by = 0.1)
#' all.equal(target = compute_normal_density(x = v), current = dnorm(v))
compute_normal_density <- function(x, mean = 0, sd = 1) {
  # exp(1), not the literal 2.71828, which is accurate to 6 digits only and moves the EAP
  # estimate in the 7th decimal
  e <- exp(1)
  result <- 1 / (sqrt(2 * pi) * sd) * e^-((x - mean)^2 / (2 * sd^2))
  return(result)
}
##########################################################################################
# INTEGRATION
##########################################################################################
#' @title Integrate by the trapezoidal rule
#' @description Integrates \code{y = f(x)} over the points \code{x}, as
#'   \code{catR::integrate.catR()} does.
#' @details With the points \eqn{x_1 < \dots < x_n} and the values \eqn{y_i = f(x_i)},
#'   \deqn{\int f(x) \, dx \approx \sum_{i=1}^{n-1} (x_{i+1} - x_i) \frac{y_i + y_{i+1}}{2}}
#' @param x numeric vector of the points of integration, in increasing order
#' @param y numeric vector of the values of the function at \code{x}
#' @return integral, a number
#' @family rating scale model
#' @export
#' @examples
#' x <- seq(from = -3, to = 3, length = 33)
#' integrate_cat(x = x, y = exp(x))
#' exp(3) - exp(-3) # the exact value
integrate_cat <- function(x, y) {
  hauteur <- x[2:length(x)] - x[1:(length(x) - 1)]
  base <- apply(cbind(y[1:(length(y) - 1)], y[2:length(y)]), 1, mean)
  result <- sum(base * hauteur)
  return(result)
}
##########################################################################################
# RESPONSE PROBABILITIES
##########################################################################################
#' @title Compute category probabilities of the rating scale model
#' @description Computes the probability of each answer category, and its first derivative,
#'   at an ability value, under the rating scale model of Andrich (1978).
#' @details The probability of category \eqn{k} of item \eqn{j} is
#'   \deqn{P(X = k \mid \theta) = \frac{\exp \sum_{t=1}^{k} D(\theta - (\lambda_j + \delta_t))}
#'   {\sum_{h=0}^{m} \exp \sum_{t=1}^{h} D(\theta - (\lambda_j + \delta_t))}}
#'   with the empty sum of category 0 equal to zero. It returns the same result as
#'   \code{catR::Pi(model = "RSM")}.
#' @param theta ability
#' @param bank matrix of item parameters, one row per item: column 1 is the location of the
#'   item \eqn{\lambda_j}, the other columns the thresholds \eqn{\delta_1} to \eqn{\delta_m},
#'   the same in every row (which makes it the rating scale and not the partial credit
#'   model); a 5-point Likert item, scored 0 to 4, needs 5 columns
#' @param D metric constant, 1 or 1.702
#' @return list of \code{Pi}, the probabilities, one row per item and one column per
#'   category, and \code{dPi}, their first derivatives
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' compute_pi_rsm(theta = 0, bank = bank)$Pi
#' # each item's probabilities add up to 1
#' rowSums(compute_pi_rsm(theta = 0, bank = bank)$Pi)
compute_pi_rsm <- function(theta, bank, D = 1) {
  bank <- rbind(bank)
  ncat <- ncol(bank)
  p <- dp <- matrix(NA, nrow(bank), ncat)
  for (i in 1:nrow(bank)) {
    dj <- v <- 0
    for (t in 1:(ncat - 1)) {
      dj <- c(dj, dj[t] + D * (theta - (bank[i, 1] + bank[i, t + 1])))
      v <- c(v, t)
    }
    v <- v[!is.na(dj)]
    dj <- dj[!is.na(dj)]
    gamma <- exp(dj)
    dgamma <- gamma * v
    sum_gamma <- sum(gamma)
    sum_dgamma <- sum(dgamma)
    n <- length(gamma)
    p[i, 1:n] <- gamma / sum_gamma
    dp[i, 1:n] <- dgamma / sum_gamma - gamma * sum_dgamma / sum_gamma^2
  }
  colnames(p) <- colnames(dp) <- paste("cat", 0:(ncat - 1), sep = "")
  rownames(p) <- rownames(dp) <- paste("Item", 1:nrow(bank), sep = "")
  result <- list(Pi = p, dPi = dp)
  return(result)
}
##########################################################################################
# ITEM INFORMATION
##########################################################################################
#' @title Compute item information of the rating scale model
#' @description Computes the Fisher information of each item at an ability value.
#' @details The information of item \eqn{j} is
#'   \deqn{I_j(\theta) = \sum_k \frac{(dP_{jk} / d\theta)^2}{P_{jk}}}
#'   Under the rating scale model every item shares the same thresholds, so every
#'   information curve has the same shape and differs only by a shift of \eqn{\lambda_j}.
#'   The test information is the sum of the item information. It returns the same result
#'   as \code{catR::Ii(model = "RSM")}.
#' @inheritParams compute_pi_rsm
#' @return list with \code{Ii}, the information of each item
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' compute_ii_rsm(theta = 0, bank = bank)
#' sum(compute_ii_rsm(theta = 0, bank = bank)$Ii) # test information
compute_ii_rsm <- function(theta, bank, D = 1) {
  bank <- rbind(bank)
  prob <- compute_pi_rsm(theta = theta, bank = bank, D = D)
  p <- prob$Pi
  dp <- prob$dPi
  ii <- as.numeric(rowSums(dp^2 / p, na.rm = TRUE))
  result <- list(Ii = ii)
  return(result)
}
##########################################################################################
# NEXT ITEM SELECTION
##########################################################################################
#' @title Choose the next item by maximum Fisher information
#' @description Picks, among the items not yet given, the one with the most information at
#'   the current ability estimate.
#' @details Among the available items \eqn{A}, the next item is
#'   \deqn{j^* = \arg\max_{j \in A} I_j(\hat\theta)}
#'   Under the rating scale model this is the item whose \eqn{\lambda_j} is nearest to
#'   \eqn{\theta}. With \code{randomesque = 1} it returns the same item as
#'   \code{catR::nextItem(model = "RSM", criterion = "MFI")}.
#' @inheritParams compute_pi_rsm
#' @param theta current ability estimate
#' @param out indices of the items already given
#' @param randomesque number of most informative items to draw one from at random: 1 is
#'   pure maximum information, 3 to 5 spreads the exposure of the items
#' @return list of \code{item}, the index of the selected item in the bank, \code{info},
#'   its information at \code{theta}, and \code{available}, the indices of the items that
#'   were still available
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' compute_next_item_rsm(theta = 0, bank = bank)
#' compute_next_item_rsm(theta = 1.5, bank = bank, out = c(4, 5))
#' # a short adaptive test
#' responses <- c()
#' administered <- c()
#' theta <- 0
#' for (step in 1:4) {
#'   item <- compute_next_item_rsm(
#'     theta = theta,
#'     bank = bank,
#'     out = administered
#'   )$item
#'   administered <- c(administered, item)
#'   responses <- c(responses, 4) # the answer, scored 0 to 4
#'   theta <- compute_eap_rsm(
#'     bank = bank[administered, , drop = FALSE],
#'     x = responses
#'   )
#'   se <- compute_eap_se_rsm(
#'     theta = theta,
#'     bank = bank[administered, , drop = FALSE],
#'     x = responses
#'   )
#'   cat(
#'     "step", step, "item", item, "theta", round(theta, digits = 4),
#'     "se", round(se, digits = 4), "\n"
#'   )
#' }
compute_next_item_rsm <- function(theta, bank, out = NULL, D = 1, randomesque = 1) {
  bank <- rbind(bank)
  available <- setdiff(1:nrow(bank), out)
  if (length(available) == 0) stop("no item left in the bank", call. = FALSE)
  info <- compute_ii_rsm(theta = theta, bank = bank[available, , drop = FALSE], D = D)$Ii
  k <- min(randomesque, length(available))
  top <- order(info, decreasing = TRUE)[1:k]
  pick <- if (k == 1) top else sample(top, 1)
  result <- list(item = available[pick], info = info[pick], available = available)
  return(result)
}
##########################################################################################
# LIKELIHOOD
##########################################################################################
#' @title Compute the likelihood of a response pattern
#' @description Computes the product, over the items, of the probability of the category
#'   given, under local independence.
#' @details With the answers \eqn{x_j},
#'   \deqn{L(\theta) = \prod_j P(X_j = x_j \mid \theta)}
#' @inheritParams compute_pi_rsm
#' @param x vector of the answers, scored 0 to m, one per row of \code{bank}
#' @return likelihood, a number
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' compute_likelihood_rsm(theta = 0, bank = bank, x = c(4, 3, 2, 1, 0))
compute_likelihood_rsm <- function(theta, bank, x, D = 1) {
  prob <- compute_pi_rsm(theta = theta, bank = bank, D = D)$Pi
  result <- 1
  for (i in 1:length(x)) result <- result * prob[i, x[i] + 1]
  return(result)
}
##########################################################################################
# EAP ESTIMATION
##########################################################################################
#' @title Compute the EAP ability estimate
#' @description Computes the expected a posteriori estimate of ability, the mean of the
#'   posterior, by quadrature over \code{nqp} points from \code{lower} to \code{upper}.
#' @details With the likelihood \eqn{L(\theta)} and the normal prior \eqn{g(\theta)},
#'   \deqn{\hat\theta = \frac{\int \theta \, L(\theta) \, g(\theta) \, d\theta}
#'   {\int L(\theta) \, g(\theta) \, d\theta}}
#'   with both integrals taken by the trapezoidal rule (\code{\link{integrate_cat}}). It
#'   returns the same result as \code{catR::eapEst(model = "RSM")}.
#' @inheritParams compute_likelihood_rsm
#' @param priorPar mean and standard deviation of the normal prior
#' @param lower,upper range of the quadrature
#' @param nqp number of quadrature points
#' @return estimate, a number
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' compute_eap_rsm(bank = bank, x = c(4, 3, 2, 1, 0))
compute_eap_rsm <- function(bank, x, D = 1, priorPar = c(0, 1), lower = -4, upper = 4, nqp = 33) {
  g <- function(s) {
    res <- NULL
    for (i in 1:length(s)) {
      res[i] <- s[i] * compute_normal_density(x = s[i], mean = priorPar[1], sd = priorPar[2]) * compute_likelihood_rsm(theta = s[i], bank = bank, x = x, D = D)
    }
    return(res)
  }
  h <- function(s) {
    res <- NULL
    for (i in 1:length(s)) {
      res[i] <- compute_normal_density(x = s[i], mean = priorPar[1], sd = priorPar[2]) * compute_likelihood_rsm(theta = s[i], bank = bank, x = x, D = D)
    }
    return(res)
  }
  nodes <- seq(from = lower, to = upper, length = nqp)
  y1 <- g(nodes)
  y2 <- h(nodes)
  result <- integrate_cat(x = nodes, y = y1) / integrate_cat(x = nodes, y = y2)
  return(result)
}
##########################################################################################
# STANDARD ERROR ESTIMATION
##########################################################################################
#' @title Compute the standard error of the EAP estimate
#' @description Computes the posterior standard deviation when \code{theta} is the EAP
#'   estimate; at any other value, the posterior root mean squared deviation around it.
#' @details With the likelihood \eqn{L(\theta)} and the normal prior \eqn{g(\theta)},
#'   \deqn{SE(\hat\theta) = \sqrt{\frac{\int (\theta - \hat\theta)^2 \, L(\theta) \, g(\theta)
#'   \, d\theta}{\int L(\theta) \, g(\theta) \, d\theta}}}
#'   It returns the same result as \code{catR::eapSem(model = "RSM")}.
#' @inheritParams compute_eap_rsm
#' @param theta EAP estimate
#' @return standard error, a number
#' @family rating scale model
#' @export
#' @examples
#' bank <- matrix(
#'   data = c(
#'     -0.560, -0.230, 1.559, 0.071, 0.129,
#'     rep(x = 1.715, times = 5),
#'     rep(x = 0.461, times = 5),
#'     rep(x = -1.265, times = 5),
#'     rep(x = -0.687, times = 5)
#'   ),
#'   nrow = 5,
#'   dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
#' )
#' x <- c(4, 3, 2, 1, 0)
#' compute_eap_se_rsm(
#'   theta = compute_eap_rsm(bank = bank, x = x),
#'   bank = bank,
#'   x = x
#' )
compute_eap_se_rsm <- function(theta, bank, x, D = 1, priorPar = c(0, 1), lower = -4, upper = 4, nqp = 33) {
  g <- function(s) {
    res <- NULL
    for (i in 1:length(s)) {
      res[i] <- (s[i] - theta)^2 * compute_normal_density(x = s[i], mean = priorPar[1], sd = priorPar[2]) * compute_likelihood_rsm(theta = s[i], bank = bank, x = x, D = D)
    }
    return(res)
  }
  h <- function(s) {
    res <- NULL
    for (i in 1:length(s)) {
      res[i] <- compute_normal_density(x = s[i], mean = priorPar[1], sd = priorPar[2]) * compute_likelihood_rsm(theta = s[i], bank = bank, x = x, D = D)
    }
    return(res)
  }
  nodes <- seq(from = lower, to = upper, length = nqp)
  y1 <- g(nodes)
  y2 <- h(nodes)
  result <- sqrt(integrate_cat(x = nodes, y = y1) / integrate_cat(x = nodes, y = y2))
  return(result)
}
