require './tax_calculation'
require './basic_tax_calculation'
require './higher_tax_calculation'
require './additional_tax_calculation'
require './personal_allowance'
require './employee_national_insurance_calculation'
require './employee_national_insurance_upper_earnings_limit_calculation'
require './income_calculator'
require 'money'
I18n.config.available_locales = :en
Money.locale_backend = :currency
Money.rounding_mode = BigDecimal::ROUND_HALF_UP

def print_csv_salary calculations
  puts "Salary, Dividends, Gross Income, Net Income, Income tax (including NIC), Monthly Net Income, Total tax, Tax %, Allowance, Basic tax, Higher tax, Additional tax, Dividend tax, NIC"
  calculations.each do |income_calculator|
    puts "#{income_calculator.salary/100}," +
      "#{income_calculator.dividend/100}, " +
      "#{income_calculator.gross_income/100}, " +
      "#{income_calculator.net_income/100}, " +
      "#{income_calculator.income_tax/100 + income_calculator.nic/100}, " +
      "#{(income_calculator.net_income/100/12).round(2)}, " +
      "#{(income_calculator.total_tax/100)}, " +
      "#{income_calculator.tax_percentage.round(2)}%," +
      "#{(income_calculator.allowance/100)}, " + 
      "#{(income_calculator.basic/100)}, " + 
      "#{(income_calculator.higher/100)}, " + 
      "#{(income_calculator.additional/100)}, " +
      "#{(income_calculator.dividend_tax/100)}, " + 
      "#{(income_calculator.total_nic/100)} "
  end
end

if __FILE__ == $0
  income = IncomeCalculator.new(19854736, 0).calculate
  print_csv_salary [income]
end