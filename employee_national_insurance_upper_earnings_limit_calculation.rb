require './tax_calculation'

class EmployeeNationalInsuranceUpperEarningsLimitCalculation < TaxCalculation
  def initialize salary, allowance = 0, rate = 0.02, floor = 5026800, ceiling = nil
    super salary, allowance, rate, floor, ceiling
  end
end