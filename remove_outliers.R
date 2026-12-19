# AI Assistance Declaration: I used ChatGPT (GPT-6.2, December 19, 2026) for function drafting, test design, documentation and reflection drafting, which I reviewed. Prompts used: see AI_Appendix.md for the actual request and screenshot-based exchanges. I verified outputs by executing the R code in RStudio, comparing the sample with boxplot.stats(), and calculating IQR limits in Excel. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

# Refined version: validate input and exclude missing/non-finite observations.
remove_outliers <- function(data) {
  if (!is.numeric(data) || is.complex(data) || !is.null(dim(data))) {
    stop("Input must be a numeric vector") # Reject unsupported inputs
  }
  data <- data[is.finite(data)] # Retain finite observations only
  if (length(data) == 0) return(numeric(0)) # Handle empty input
  q1 <- quantile(data, 0.25) # First quartile
  q3 <- quantile(data, 0.75) # Third quartile
  iqr <- q3 - q1 # Interquartile range
  lower <- q1 - 1.5 * iqr # Lower threshold
  upper <- q3 + 1.5 * iqr # Upper threshold
  return(data[data >= lower & data <= upper]) # Preserve original order
}
