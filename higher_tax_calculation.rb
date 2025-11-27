require './tax_calculation.rb'

class HigherTaxCalculation < TaxCalculation

  def initialize salary, allowance, rate = 0.4, floor = 3770001, ceiling = 12514000
    super salary, allowance, rate, floor, ceiling
  end

end