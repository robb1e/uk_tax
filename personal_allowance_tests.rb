require 'rspec'
require './personal_allowance'
require './basic_tax_calculation'
require './higher_tax_calculation'

RSpec.describe 'Personal allowance' do
  it 'shows how much taxable income for each band' do
    expect(personal_allowance(-100)).to eq(1257000)
    expect(personal_allowance(0)).to eq(1257000)
    expect(personal_allowance(5000)).to eq(1257000)
    expect(personal_allowance(1257000)).to eq(1257000)
    expect(personal_allowance(10000000)).to eq(1257000)
    expect(personal_allowance(10000100)).to eq(1256950)
    expect(personal_allowance(10000200)).to eq(1256900)
    expect(personal_allowance(11257000)).to eq(628500)
    expect(personal_allowance(12514000)).to eq(0)
    expect(personal_allowance(20000000)).to eq(0)
  end

  it 'does not impact basic tax band' do
    calculation = BasicTaxCalculation.new(11257000, 628500).calculate # mid allowance rate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)

    calculation = BasicTaxCalculation.new(13000000, 0).calculate
    expect(calculation.taxable_income).to eq(3770000)
    expect(calculation.tax).to eq(754000)
  end

  it 'increases higher tax band' do
    calculation = HigherTaxCalculation.new(11257000).calculate
    expect(calculation.taxable_income).to eq(6858500)
    expect(calculation.tax).to eq(2743400)

    calculation = HigherTaxCalculation.new(20000000).calculate
    expect(calculation.taxable_income).to eq(8743900)
    expect(calculation.tax).to eq(3497560)
  end
end