# Practice data only: 10 imaginary miners

# Assumptions for this example:
# - ALL 10 miners are eligible at baseline and have no prior CWP diagnosis
# - ALL 10 are observed for the full five-year follow up.
# - TRUE means a new CWP diagnosis occurs during those five years.

practice_miners <- data.frame(
  had_new_cwp_diagnosis_within_5_years = c(
    TRUE, TRUE, TRUE, FALSE, FALSE,
    FALSE, FALSE, FALSE, FALSE, FALSE
  )
)

# Calculate the denominator, numerator, and percentage
denominator <- nrow(practice_miners)
numerator <- sum(practice_miners$had_new_cwp_diagnosis_within_5_years)
percentage <- numerator / denominator * 100

# Display the results
denominator
numerator
percentage
