require './tax_calculation'

class DividendTaxCalculation
  
  attr_reader :salary, :dividend, :dividend_allowance, :personal_allowance, :remaining_personal_allowance,
   :taxable_basic, :tax_basic, :rate_basic, :basic_threshold,
   :taxable_higher, :tax_higher, :rate_higher, :higher_threshold,
   :taxable_additional, :tax_additional, :rate_additional, :threshold_additional

  def initialize salary, dividend, dividend_allowance = 50000, higher_threshold = 5027000, additional_threshold = 12514000, rate_basic = 0.0875, rate_higher = 0.3375, rate_additional = 0.3935, personal_allowance = 1257000, basic_threshold = 1257000
    @salary = salary
    @dividend = dividend
    @dividend_allowance = dividend_allowance
    @personal_allowance = personal_allowance
    @higher_threshold = higher_threshold
    @additional_threshold = additional_threshold
    @rate_basic = rate_basic
    @rate_higher = rate_higher
    @rate_additional = rate_additional
    @basic_threshold = basic_threshold
  end

  def calculate

    calculate_remaining_personal_allowance
    if @dividend <= @dividend_allowance || (@salary + @dividend) <= (@remaining_personal_allowance + @dividend_allowance)
      @taxable_basic = 0
      @taxable_higher = 0
      @taxable_additional = 0
      @tax_basic = 0
      @tax_higher = 0
      @tax_additional = 0
    else
      calculate_basic
      calculate_higher
      calculate_additional
    end

    return self
  end

  private

  def calculate_remaining_personal_allowance
    @remaining_personal_allowance = [@basic_threshold - @salary, 0].max
    @dividend_allowance = @dividend_allowance + @remaining_personal_allowance
  end

  def calculate_basic
    if @salary < @higher_threshold
      taxable_income = @salary + @dividend - @dividend_allowance
      max = @higher_threshold - @salary - @dividend_allowance
      taxable_actual = @dividend - @dividend_allowance
      @taxable_basic = [max, taxable_actual].min
      @tax_basic = @taxable_basic * @rate_basic
    else
      @taxable_basic = 0
      @tax_basic = 0
    end
  end

  def calculate_higher
    if @salary >= @additional_threshold || (@salary + @dividend) <= @higher_threshold
      @taxable_higher = 0
      @tax_higher = 0
    else
      lower_limit = [@higher_threshold, @salary].max
      upper_limit = [@additional_threshold, @salary + @dividend].min

      @taxable_higher = upper_limit - lower_limit
      @tax_higher = @taxable_higher * @rate_higher
    end
  end

  def calculate_additional
    income = @salary + @dividend
    if income <= @additional_threshold
      @taxable_additional = 0
      @tax_additional = 0
    elsif @salary <= @additional_threshold
      @taxable_additional = income - @additional_threshold
      @tax_additional = @taxable_additional * @rate_additional
    else
      @taxable_additional = @dividend - @dividend_allowance
      @tax_additional = @taxable_additional * @rate_additional
    end
  end
end





class OldDividendTaxCalculation
  attr_reader :salary, :dividend, :allowance, :tax, :threshold, :taxable_income, :floor

  def initialize salary, dividend,dividend_allowance, rate, floor, threshold
    @salary = salary
    @dividend = dividend
    @dividend_allowance =dividend_allowance
    @threshold = threshold
    @rate = rate
    @floor = floor
  end  

  def calculate 
    if taxable < 0 || @dividend <= @dividend_allowance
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

class OldBasicDividendTaxCalculation < OldDividendTaxCalculation

  def initialize salary, dividend,dividend_allowance = 50000, rate = 0.0875, floor = 0, threshold = 5027000  
    super salary, dividend,dividend_allowance, rate, floor, threshold
  end
  
end

class OldHigherDividendTaxCalculation < OldDividendTaxCalculation
  def initialize salary, dividend,dividend_allowance = 0, rate = 0.3375, floor = 5027000, threshold = 12514000
    super salary, dividend,dividend_allowance, rate, floor, threshold
  end

  def taxable
    income = @salary + @dividend
    if income > @floor && @dividend > @dividend_allowance
      @salary + @dividend - @floor
    else
      0
    end
  end
end