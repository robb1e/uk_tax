require 'rspec'
require './dividend_tax_calculator'

RSpec.describe 'dividend tax calculations' do

  context 'basic rate' do

    it 'calcuates zero rate' do 
      calculation = BasicDividendTaxCalculation.new(10000000, 50000).calculate
      expect(calculation.taxable_income).to eq(0)
      expect(calculation.tax).to eq(0)    
    end

    it 'calculates mid rate' do
      calculation = BasicDividendTaxCalculation.new(1257000, 2000000).calculate
      expect(calculation.taxable_income).to eq(1950000)
      expect(calculation.tax).to eq(170625)
    end

    it 'calculates dividend tax where salary in already in higher band' do
      calculation = BasicDividendTaxCalculation.new(6000000, 10000000).calculate
      expect(calculation.taxable_income).to eq(0)
      expect(calculation.tax).to eq(0)
    end

    it 'calcuates max rate' do
      calculation = BasicDividendTaxCalculation.new(1257000, 10000000).calculate
      expect(calculation.taxable_income).to eq(3720000)
      expect(calculation.tax).to eq(325500)
    end

  end

end