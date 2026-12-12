class CarInstallmentCalculator {
  static double calculateMonthlyInstallment({
    required double carPrice,
    required double downPaymentPercent,
    required int loanMonths,
    required double annualInterestRate,
  }) {
    if (loanMonths <= 0) {
      return 0.0;
    }

    final double downPayment = carPrice * downPaymentPercent / 100.0;
    final double loanAmount = carPrice - downPayment;
    final double totalInterest =
        loanAmount * (annualInterestRate / 100.0) * (loanMonths / 12.0);
    final double monthlyInstallment = (loanAmount + totalInterest) / loanMonths;

    return monthlyInstallment;
  }
}
