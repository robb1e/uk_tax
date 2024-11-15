require './income_calculator'
require 'money'
I18n.config.available_locales = :en
Money.locale_backend = :currency
Money.rounding_mode = BigDecimal::ROUND_HALF_UP

def print_csv options
  puts "Salary, Dividend, Income tax, Dividend tax, National Insurance Contribution, Takehome, Tax percentage"
  options.each do |summary|
    puts "#{summary.salary/100}," +
      "#{summary.dividend/100}, " +  
      "#{summary.income_tax/100}, " +
      "#{summary.dividend_tax/100}, " +
      "#{summary.national_insurance_contribution/100}, " +
      "#{summary.takehome/100}, " +
      "#{summary.tax_percentage}%"
  end
end

if __FILE__ == $0

  options = []
  0.times do
    salary = rand(1257000..30000000)
    dividend = rand(1800000..30000000)
    options << IncomeCalculator.new(salary, dividend).calculate
  end

  options << IncomeCalculator.new(1257000, 5796800)
  #options << IncomeCalculator.new(20000000, 0).calculate
  #options << IncomeCalculator.new(21800000, 0).calculate

  print_csv options

end