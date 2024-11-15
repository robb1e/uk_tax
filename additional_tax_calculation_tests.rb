require 'rspec'
require './additional_tax_calculation'

RSpec.describe 'additional tax calculations' do

  it 'calculates zero rate' do
    calculation = AdditionalTaxCalculation.new(0).calculate
    expect(calculation.rate).to eq(0.45)
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = AdditionalTaxCalculation.new(2500000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = AdditionalTaxCalculation.new(5027000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = AdditionalTaxCalculation.new(7027000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = AdditionalTaxCalculation.new(12514000).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)
  end

  it 'calculates additional rate' do
    calculation = AdditionalTaxCalculation.new(20000000).calculate
    expect(calculation.taxable_income).to eq(7486000)
    expect(calculation.tax).to eq(3368700)

    calculation = AdditionalTaxCalculation.new(22514000).calculate
    expect(calculation.taxable_income).to eq(10000000)
    expect(calculation.tax).to eq(4500000)
  end
  
end