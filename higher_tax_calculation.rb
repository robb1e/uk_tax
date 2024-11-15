require './tax_calculation.rb'

class HigherTaxCalculation < TaxCalculation

  def initialize salary, allowance = 0, rate = 0.4, floor = 5027000, ceiling = 12514000
    super salary, allowance, rate, floor, ceiling
  end

end