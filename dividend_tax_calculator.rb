require './tax_calculation.rb'

class DividendTaxCalculation
  attr_reader :salary, :dividend, :allowance, :tax, :threshold, :taxable_income, :floor

  def initialize salary, dividend, allowance, rate, floor, threshold
    @salary = salary
    @dividend = dividend
    @allowance = allowance
    @threshold = threshold
    @rate = rate
    @floor = floor
  end  

  def calculate 
    if taxable < 0 || @dividend <= @allowance
      @taxable_income = 0
      @tax = 0
    else
      @taxable_income = taxable
      @tax = @taxable_income * @rate
    end

    return self
  end

  def taxable
    raise NotImplementedError.new
  end
end

class BasicDividendTaxCalculation < DividendTaxCalculation

  def initialize salary, dividend, allowance = 50000, rate = 0.0875, floor = 0, threshold = 5027000  
    super salary, dividend, allowance, rate, floor, threshold
  end
  
end

class HigherDividendTaxCalculation < DividendTaxCalculation
  def initialize salary, dividend, allowance = 0, rate = 0.3375, floor = 5027000, threshold = 12514000
    super salary, dividend, allowance, rate, floor, threshold
  end

  def taxable
    income = @salary + @dividend
    if income > @floor && @dividend > @allowance
      @salary + @dividend - @floor
    else
      0
    end
  end
end