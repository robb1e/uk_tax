require 'rspec'
require './basic_dividend_tax_calculator'

RSpec.describe 'dividend tax calculations' do

  it 'calcuates zero rate when income is less than threshold' do 
    calculation = HigherDividendTaxCalculation.new(2000000, 2000000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)    
  end

  it 'calculates mid rate' do
    calculation = HigherDividendTaxCalculation.new(1257000, 5796800).calculate
    expect(calculation.taxable_income).to eq(2026800)
    expect(calculation.tax).to eq(684045)
  end

  it 'calculates dividend tax where salary is under the higher band threshold' do
    calculation = HigherDividendTaxCalculation.new(5027000 - 50000, 1000000).calculate
    expect(calculation.taxable_income).to eq(950000)
    expect(calculation.tax).to eq(320600)
  end

  it 'calculates dividend tax where salary is at higher band' do
    calculation = HigherDividendTaxCalculation.new(5027000, 1000000).calculate
    expect(calculation.taxable_income).to eq(950000)
    expect(calculation.tax).to eq(320600)
  end

  it 'calcuates max rate' do
    calculation = HigherDividendTaxCalculation.new(1257000, 10000000).calculate
    expect(calculation.taxable_income).to eq(3720000)
    expect(calculation.tax).to eq(325500)
  end

end