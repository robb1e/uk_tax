require './tax_calculation.rb'

class BasicTaxCalculation < TaxCalculation
  attr_reader :rate, :cap

  def initialize salary, allowance, rate = 0.2, floor = 0, ceiling = 3770000
    super salary, allowance, rate, floor, ceiling
  end

  def calculate

    @ceiling = @ceiling + @allowance
    @floor = @floor + @allowance

    @taxable_income = @income - @floor
    
    if @taxable_income <= 0
      @taxable_income = 0
    elsif @ceiling.nil? || @taxable_income <= @ceiling
      @tax = @taxable_income * @rate
    else
      @taxable_income = @ceiling - @floor
      @tax = @taxable_income * @rate
    end

    return self
  end
  
end