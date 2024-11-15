require 'rspec'
require './income_calculator'

RSpec.describe 'Income calculator' do
  it 'sums taxes' do
    salary = 20000000
    dividend = 10000000
    income_tax = 1005400 + 2994800 + 3368700 + 3915325

    income_calculator = IncomeCalculator.new(salary, dividend).calculate
    expect(income_calculator.income_tax).to eq(income_tax)
  end

  it 'calcs allowance' do
    expect(IncomeCalculator.new(0, 0).calculate.allowance).to eq(1257000)
    expect(IncomeCalculator.new(10000000, 0).calculate.allowance).to eq(1257000)
    expect(IncomeCalculator.new(11257000, 0).calculate.allowance).to eq(628500)
    expect(IncomeCalculator.new(12514000, 0).calculate.allowance).to eq(0)
  end

  it 'calcs total income' do
    expect(IncomeCalculator.new(100, 100).calculate.gross_income).to eq(200)
  end
end