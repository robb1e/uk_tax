require './tax_calculator'

if __FILE__ == $0

  calculations = []
  0.times do
    salary = rand(1257000..20000000)
    dividends = rand(1800000..20000000)
    calculations << IncomeCalculator.new(salary, dividends).calculate
  end

  (1000000..30000000).step(1000000) do |salary|
    calculations << IncomeCalculator.new(salary, 0).calculate  
  end
  #calculations << IncomeCalculator.new(10000000, 0).calculate
  #calculations << IncomeCalculator.new(15000000, 0).calculate
  #calculations << IncomeCalculator.new(17500000, 0).calculate
  #calculations << IncomeCalculator.new(20000000, 0).calculate
  #calculations << IncomeCalculator.new(21800000, 0).calculate

  print_csv_salary calculations

end