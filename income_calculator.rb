require './personal_allowance'
require './basic_tax_calculation'
require './higher_tax_calculation'
require './additional_tax_calculation'
require './dividend_tax_calculator'
require './employee_national_insurance_calculation'
require './employee_national_insurance_upper_earnings_limit_calculation'

class IncomeCalculator
  
  attr_reader :salary, :dividend, :gross_income, :allowance, :total_income
  attr_reader :basic, :higher, :additional, :income_tax, :dividend_tax
  attr_reader :total_nic, :nic, :nic_uel
  attr_reader :total_tax, :net_income, :tax_percentage

  def initialize salary, dividend
    @salary = salary
    @dividend = dividend
  end

  def calculate
    @total_income = @salary + @dividend
    @allowance = personal_allowance(salary)
    @basic = BasicTaxCalculation.new(salary, allowance).calculate.tax
    @higher = HigherTaxCalculation.new(salary, allowance).calculate.tax
    @additional = AdditionalTaxCalculation.new(salary).calculate.tax
    @nic = EmployeeNationalInsuranceCalculation.new(salary).calculate.tax
    @nic_uel = EmployeeNationalInsuranceUpperEarningsLimitCalculation.new(salary).calculate.tax
    
    @total_nic = @nic + @nic_uel
    @dividend_tax = DividendTaxCalculation.new(@salary, @dividend).calculate.tax
    @income_tax = @basic + @higher + @additional + @dividend_tax
    @total_tax = @income_tax + @total_nic
    @gross_income = @salary + @dividend
    @net_income = @gross_income - @total_tax

    if 0 == @gross_income
      @tax_percentage = 0  
    else
      @tax_percentage = (@total_tax / @gross_income * 100).round(2)
    end

    return self
  end
end
