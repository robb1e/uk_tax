require './tax_calculation.rb'

class AdditionalTaxCalculation < TaxCalculation

  def initialize salary, allowance = 0, rate = 0.45, floor = 12514000
    super salary, allowance, rate, floor
  end

end