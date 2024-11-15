require './tax_calculation.rb'

class BasicTaxCalculation < TaxCalculation
  attr_reader :rate, :cap

  def initialize salary, allowance, rate = 0.2, floor = 0, cap = 5027000
    super salary, allowance, rate, floor, cap
  end
  
end