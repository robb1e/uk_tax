class TaxCalculation 
  attr_accessor :income, :allowance, :taxable_income, :tax, :rate, :floor, :ceiling
  
  def initialize income, allowance, rate, floor, ceiling = nil
    @income = income
    @allowance = allowance
    @rate = rate
    @floor = floor
    @ceiling = ceiling
    @tax = 0
  end

  def calculate
    @taxable_income = @income - @allowance - @floor
    
    if @taxable_income <= 0
      @taxable_income = 0
    elsif @ceiling.nil? || @taxable_income <= @ceiling
      @tax = @taxable_income * @rate
    else
      @taxable_income = @ceiling - @allowance - @floor
      @tax = @taxable_income * @rate
    end

    return self
  end
end