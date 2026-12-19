# AI interaction record

**AI Assistance Declaration:** I used ChatGPT (GPT-6.2, December 19, 2026) for function drafting, test design, documentation and reflection drafting, which I reviewed. Prompts used: see AI_Appendix.md for the actual request and screenshot-based exchanges. I verified outputs by executing the R code in RStudio, comparing the sample with boxplot.stats(), and calculating IQR limits in Excel. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

## Actual prompts and inputs

- The coursework request established the six assignments, the goal of minimizing repetitive manual work, and the requirement for genuine evidence. The user subsequently stated: “as long as we are not fabricating data or faking screenshots. Let's get started” (excerpt).
- After R setup the user confirmed, “okay, both are created”. ChatGPT proposed the IQR function as the shared A03/A01 exercise and supplied the initial implementation and tests.
- The student supplied a screenshot of the initial R execution showing the missing-value error. ChatGPT proposed a refined function with numeric-vector validation and exclusion of non-finite values, plus edge-case tests.
- The student supplied the refined R output and an Excel screenshot. ChatGPT interpreted the observed outputs and proposed reusing the verified function for Markdown documentation.
- The user asked “that's how it should look like?” with a screenshot of the Console. ChatGPT explained how to open the R Markdown file and knit it. The student supplied a successful HTML preview.
- The user requested “draft my reflection and I will review.” ChatGPT drafted the reflections, which the user accepted without changes.

The interactions used the course task descriptions and screenshot feedback as prompts rather than reproducing the suggested seed prompts verbatim.

## Key response content

- **Function design:** calculate Q1 and Q3, compute IQR, retain values inside the 1.5-IQR limits.
- **Debugging:** the initial quantile call does not accept missing values by default; remove non-finite observations before calculating the quartiles, validate the input and return an empty vector if no finite observations remain.
- **Validation:** compare the output with `boxplot.stats()` for the sample; verify limits independently using spreadsheet quartiles. Quartile conventions can differ on other samples, so agreement on this sample is not proof of general equivalence.
- **Documentation:** use Overview, Installation, Project files, Example usage, Method and limitations, Verification, License and AI assistance disclosure; document the function in R Markdown with executable chunks.
- **Review:** the student ran the scripts, supplied genuine results and reviewed the written reflections.
