require 'rspec'
require_relative 'basic_tax_calculation'

RSpec.describe 'basic tax calculations' do
  it 'calculates 0 rates' do
    calculation = BasicTaxCalculation.new(0, 1275000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.rate).to eq(0.2)
    expect(calculation.tax).to eq(0)

    calculation = BasicTaxCalculation.new(600000, 1257000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = BasicTaxCalculation.new(1257000, 1257000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)
  end

  it 'calculates partial rates' do
    calculation = BasicTaxCalculation.new(2257000, 1257000).calculate
    expect(calculation.taxable_income).to eq(1000000)
    expect(calculation.tax).to eq(200000)
  end

  it 'calculates max rates' do
    calculation = BasicTaxCalculation.new(5027000, 1257000).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)

    calculation = BasicTaxCalculation.new(6392200, 1257000).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)

    calculation = BasicTaxCalculation.new(10000000, 1257000).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)
  end

  it 'removes allowance' do
    calculation = BasicTaxCalculation.new(13000000, 0).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)

    calculation = BasicTaxCalculation.new(20000000, 0).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)
  end
end