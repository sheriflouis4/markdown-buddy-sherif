# Numeric outlier detection in R

**Sherif Louis | BDA400 | Assignment 1 — Markdown Buddy**

**AI Assistance Declaration:** I used ChatGPT (GPT-6.2, December 19, 2026) for function drafting, test design, documentation and reflection drafting, which I reviewed. Prompts used: see AI_Appendix.md for the actual request and screenshot-based exchanges. I verified outputs by executing the R code in RStudio, comparing the sample with boxplot.stats(), and calculating IQR limits in Excel. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

## Overview

This small R project demonstrates how to remove unusual numeric observations using the interquartile range (IQR). It uses synthetic data rather than confidential or personal information. The function also handles non-finite values and validates its input.

## Installation

- Install R and RStudio Desktop.
- No additional R packages are needed for the function itself.
- To render the documentation, install `rmarkdown` and `knitr` if needed.

```r
install.packages(c("rmarkdown", "knitr"))
```

## Project files

| File | Purpose |
| --- | --- |
| `remove_outliers.R` | Reusable numeric outlier function |
| `Function_Documentation.Rmd` | Purpose, inputs, outputs and runnable example |
| `README.md` | Project overview and usage instructions |
| `Reflection.md` | Reviewed reflection |
| `AI_Appendix.md` | Prompt and response record |
| `RMarkdown_Preview.png` | Cropped screenshot of successful HTML rendering |

## Example usage

Open RStudio in the directory containing the files and run:

```r
source("remove_outliers.R")
sample_data <- c(10, 12, 14, 16, 18, 20, 100)
remove_outliers(sample_data)
```

Observed output from the RStudio test:

```text
[1] 10 12 14 16 18 20
```

## Method and limitations

The function calculates the first and third quartiles, then retains observations within 1.5 IQRs of those quartiles. It preserves the order of the remaining finite observations. Missing and infinite values are removed. If all values are missing, the output is an empty numeric vector. A nonnumeric input raises an error.

An outlier flag does not establish that an observation is erroneous. In real analysis, a domain-specific decision should precede removal. Quartile conventions can also differ across implementations.

## Verification

The initial function failed when presented with missing values. The refined version was tested in RStudio using an extreme observation, missing values, an entirely missing vector and a constant vector. The student also checked the outlier using R's `boxplot.stats()` and calculated the IQR thresholds in Microsoft Excel. Excel returned a lower limit of 4 and upper limit of 28, consistent with exclusion of 100.

## License

Coursework example; no open-source license has been selected.

## AI assistance disclosure

ChatGPT assisted with the initial and refined function, testing approach and documentation draft. The student reviewed the reflection and executed the R Markdown preview successfully. The final documentation replaces the draft declaration and adds the prompt appendix and reflection. See `AI_Appendix.md` for the interaction record. The README follows the overview, installation and usage structure illustrated by the [dplyr README](https://github.com/tidyverse/dplyr) and [GitHub Markdown guide](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax).
