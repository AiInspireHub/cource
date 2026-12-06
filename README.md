# Simple Interest Calculator

A simple interest calculator helps you calculate the interest earned or paid on a principal amount over a specified period at a fixed annual interest rate.

## Formula

\[
\text{Simple Interest (SI)} = \frac{P \times R \times T}{100}
\]

Where:

- **P** = Principal amount (the initial amount of money)
- **R** = Annual interest rate (in percent)
- **T** = Time (in years)

To calculate the total amount:

\[
\text{Total Amount} = P + SI
\]

## Example

Suppose you deposit or borrow **$1,000** at an annual interest rate of **5%** for **2 years**.

1. Principal (P) = $1,000
2. Rate (R) = 5%
3. Time (T) = 2 years

\[
SI = \frac{1000 \times 5 \times 2}{100} = 100
\]

- **Simple interest:** $100
- **Total amount:** $1,000 + $100 = **$1,100**

## How to Use

1. Enter the principal amount.
2. Enter the annual interest rate as a percentage.
3. Enter the time period in years.
4. Calculate the simple interest using the formula above.
5. Add the interest to the principal to get the total amount.

## Basic Algorithm

1. Read the principal amount, annual rate, and time in years.
2. Calculate interest: `(principal * rate * time) / 100`.
3. Calculate total amount: `principal + interest`.
4. Display both results.

## Input Validation

- Principal should be zero or greater.
- Annual interest rate should be zero or greater.
- Time should be zero or greater.
- Make sure all inputs are valid numbers.
- If the time is entered in months, convert it to years by dividing by 12. For days, use the day-count convention specified by the application.

## Notes

- This calculator uses **simple interest**, which is calculated only on the original principal.
- It does not calculate compound interest, where interest is added to the balance and can itself earn interest.
- Results use the same currency unit as the principal amount.

## License

Add a license file to this repository if you intend to distribute or reuse this project under specific terms.
