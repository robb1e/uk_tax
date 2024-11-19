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

HIGHER_TAX_THRESHOLD = 5027000
ADDITIONAL_TAX_THRESHOLD = 12514000

EMPLOYEE_NATIONAL_INSURANCE_RATE = 0.138
NATIONAL_INSURANCE_PRIMARY_THRESHOLD = 1257600
NATIONAL_INSURANCE_UPPER_EARNINGS_LIMIT = 5026800
EMPLOYEE_NATIONAL_INSURANCE_LOWER_THRESHOLD = 909600

CORPORATION_TAX_SMALL_PROFIT_RATE = 0.19
CORPORATION_TAX_MARGIN_PROFIT_RATE = 0.25
CORPORATION_TAX_SMALL_PROFIT_THRESHOLD = 5000000
CORPORATION_TAX_MAIN_PROFIT_THRESHOLD = 25000000

DIVIDENDS_ALLOWANCE = 50000
DIVIDENDS_BASIC_RATE = 0.0875
DIVIDENDS_HIGHER_RATE = 0.3375
DIVIDENDS_ADDITIONAL_RATE = 0.3935

def employers_national_insurance amount
  if amount < EMPLOYEE_NATIONAL_INSURANCE_LOWER_THRESHOLD
    0
  else
    ((amount - EMPLOYEE_NATIONAL_INSURANCE_LOWER_THRESHOLD) * EMPLOYEE_NATIONAL_INSURANCE_RATE).round
  end
end

def corporation_tax profit
  if profit <= CORPORATION_TAX_SMALL_PROFIT_THRESHOLD
    profit * CORPORATION_TAX_SMALL_PROFIT_RATE
  elsif profit >= CORPORATION_TAX_MAIN_PROFIT_THRESHOLD
    profit * CORPORATION_TAX_MARGIN_PROFIT_RATE
  else
    relief = (CORPORATION_TAX_MAIN_PROFIT_THRESHOLD - profit) * 3 / 200
    (profit * CORPORATION_TAX_MARGIN_PROFIT_RATE) - relief
  end
end

def dividends_tax dividends, other_income
  relief = dividends - DIVIDENDS_ALLOWANCE
  total_income = other_income + dividends

  if dividends < DIVIDENDS_ALLOWANCE
    0
  elsif total_income < HIGHER_TAX_THRESHOLD
    relief * DIVIDENDS_BASIC_RATE
  elsif total_income < ADDITIONAL_TAX_THRESHOLD
    relief * DIVIDENDS_HIGHER_RATE
  else
    relief * DIVIDENDS_ADDITIONAL_RATE
  end
end

def profit revenue, salary, pension, employers_national_insurance
  revenue - salary - pension - employers_national_insurance
end

def balance revenue, income, pension, taxes
  revenue - income - pension - taxes
end

def number_to_currency value
  Money.from_cents(value, "GBP").format
end

def summary pension, revenue, salary, dividends

  income_calculator = IncomeCalculator.new(salary, dividends).calculate

  enic = employers_national_insurance(salary)
  profit = profit(revenue, salary, pension, enic)
  corp_tax = corporation_tax(profit)
  
  total_tax = income_calculator.total_tax + corp_tax

  percentage = (total_tax / income_calculator.total_income) * 100
  balance = balance(revenue, income_calculator.total_income, pension, total_tax)
  gross_income = salary + dividends

  {
    pension: pension,
    revenue: revenue,
    salary: income_calculator.salary,
    dividends: income_calculator.dividend,
    gross_income: gross_income,
    allowance: income_calculator.allowance,
    basic: income_calculator.basic,
    higher: income_calculator.higher,
    additional: income_calculator.additional,
    nic: income_calculator.nic,
    enic: enic,
    profit: profit,
    corp_tax: corp_tax,
    dividend_tax: income_calculator.dividend_tax,
    total_income: income_calculator.total_income,
    total_income_tax: income_calculator.income_tax,
    net_income: income_calculator.net_income,
    total_tax: total_tax,
    percentage: percentage,
    income_tax_percentage: income_calculator.tax_percentage,
    balance: balance }
end

def print_long summary

  puts "EMPLOYEE ********************************"
  puts "Salary:                       #{number_to_currency summary[:salary]}"
  puts "Dividends:                    #{number_to_currency summary[:dividends]}"
  puts "Pension:                      #{number_to_currency summary[:pension]}"
  puts "Allowance:                    #{number_to_currency summary[:allowance]}"
  puts "Basic:                        #{number_to_currency summary[:basic]}"
  puts "Higher:                       #{number_to_currency summary[:higher]}"
  puts "Additional:                   #{number_to_currency summary[:additional]}"
  puts "Dividend tax:                 #{number_to_currency summary[:dividend_tax]}"
  puts "National Insurance:           #{number_to_currency summary[:nic]}"
  puts "Net income:                   #{number_to_currency summary[:net_income]}"
  puts "COMPANY *********************************"
  puts "Revenue:                      #{number_to_currency summary[:revenue]}"                  
  puts "Profit:                       #{number_to_currency summary[:profit]}"                  
  puts "Employers NI:                 #{number_to_currency summary[:enic]}"
  puts "SUMMARY *********************************"
  puts "Income tax:                   #{number_to_currency summary[:total_income_tax]}"
  puts "Corporation tax:              #{number_to_currency summary[:corp_tax]}"
  puts "ENIC tax:                     #{number_to_currency summary[:enic]}"
  puts "Total tax (inc NI):           #{number_to_currency summary[:total_tax]}"
  puts "Percentage tax:               #{summary[:percentage].round(2)}%"
  puts "Balance:                      #{number_to_currency summary[:balance]}"
end

def print_short summary
  puts "******************"
  puts "salary #{number_to_currency summary[:salary]}, dividends #{number_to_currency summary[:dividends]}, revenue: #{number_to_currency summary[:revenue]}, profit: #{number_to_currency summary[:profit]} balance: #{number_to_currency summary[:balance]}"
  puts "percentage tax: #{summary[:percentage].round(2)}%"
end

def print_profit summary
  puts "PROFIT"
  puts "------"
  puts "Revenue: #{number_to_currency summary[:revenue]}"
  puts "Salary:  #{number_to_currency summary[:salary]}"
  puts "Pension: #{number_to_currency summary[:pension]}"
  puts "ENIC:    #{number_to_currency summary[:enic]}"
  puts "___________________"
  puts "Profit:  #{number_to_currency summary[:profit]}"
  puts "Balance: #{number_to_currency summary[:balance]}"
end

def print_income_tax summary
  puts "INCOME TAX"
  puts "----------"
  puts "Salary: #{summary[:salary]}"
  puts "Basic:  #{summary[:basic]}"
  puts "Higher: #{summary[:higher]}"
  puts "Additional: #{summary[:additional]}"
end

def print_csv options
  puts "Salary, Dividends, Gross income, Net income, Pension, Allowance, Basic tax, Higher tax, Additional tax, Dividend tax, Sub-total income tax, National Insurance, Total income tax (inc NIC), Income tax %, Revenue, Profit, Balance, Employers NIC, Corporation tax, Total Corp taxes (inc ENIC), Total taxes"
  options.each do |summary|
    puts "#{summary[:salary]/100}," +
      "#{summary[:dividends]/100}, " +
      "#{summary[:gross_income]/100}, " +
      "#{summary[:net_income]/100}, " +
      "#{summary[:pension]/100}, " +
      "#{summary[:allowance]/100}, " +
      "#{summary[:basic]/100}, " +
      "#{summary[:higher]/100}, " +
      "#{summary[:additional]/100}, " +
      "#{summary[:dividend_tax]/100}, " +
      "#{summary[:total_income_tax]/100}, " +
      "#{summary[:nic]/100}, " +
      "#{summary[:total_income_tax]/100 + summary[:nic]/100}, " +
      "#{summary[:income_tax_percentage].round(2)}%," +
      "#{summary[:revenue]/100}, " + 
      "#{summary[:profit]/100}, " + 
      "#{summary[:balance]/100}, " + 
      "#{summary[:enic]/100}, " + 
      "#{summary[:corp_tax]/100}, " + 
      "#{summary[:corp_tax]/100 + summary[:enic]/100}, " + 
      "#{summary[:corp_tax]/100 + summary[:enic]/100 + summary[:total_income_tax]/100 + summary[:nic]/100} "
  end
end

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
  revenue = 30000000
  options = []
  100000.times do
    pension = rand(0..6000000)
    salary = rand(1257000..30000000)
    dividend = rand(1800000..30000000)
    s = summary(pension, revenue, salary, dividend)
    if s[:balance] > 0 && s[:profit] > 0
      options << s
    end
  end

  bradley = summary(5562600, 16000000, 1257000, 5796800)
  options << bradley

  #print_long bradley
  print_csv options
end