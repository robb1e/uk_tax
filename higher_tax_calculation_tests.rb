require 'rspec'
require './higher_tax_calculation'

RSpec.describe 'higher tax calculations' do

  it 'calculates zero rate' do
    calculation = HigherTaxCalculation.new(0).calculate
    expect(calculation.rate).to eq(0.4)
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = HigherTaxCalculation.new(2500000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = HigherTaxCalculation.new(5027000).calculate
    expect(calculation.rate).to eq(0.4)
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)
  end

  it 'calculates mid rate' do
    calculation = HigherTaxCalculation.new(7027000).calculate
    expect(calculation.taxable_income).to eq(2000000)
    expect(calculation.tax).to eq(800000)

    calculation = HigherTaxCalculation.new(12514000).calculate
    expect(calculation.taxable_income).to eq(7487000)
    expect(calculation.tax).to eq(2994800)
  end

  it 'calculates max rate' do
    calculation = HigherTaxCalculation.new(20000000).calculate
    expect(calculation.taxable_income).to eq(7487000)
    expect(calculation.tax).to eq(2994800)
    
    calculation = HigherTaxCalculation.new(22514000).calculate
    expect(calculation.taxable_income).to eq(7487000)
    expect(calculation.tax).to eq(2994800)
  end

end