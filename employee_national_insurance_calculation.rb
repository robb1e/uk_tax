require './tax_calculation.rb'

class EmployeeNationalInsuranceCalculation < TaxCalculation
  def initialize salary, allowance = 0, rate = 0.08, floor = 1257600, ceiling = 5026800
    super salary, allowance, rate, floor, ceiling
  end
end