require 'rspec'
require './dividend_tax_calculator'

RSpec.describe 'dividend tax calculations' do

  context 'personal allowance' do
    it 'calculates zero rate within personal allowance' do
      calculation = DividendTaxCalculation.new(0, 1257000).calculate
      expect(calculation.taxable_basic).to eq(0)
      expect(calculation.tax_basic).to eq(0)    
    end

    it 'calculates zero rate within personal allowance plus dividend allowance' do
      calculation = DividendTaxCalculation.new(0, 1307000).calculate
      expect(calculation.taxable_basic).to eq(0)
      expect(calculation.tax_basic).to eq(0)    
    end

    it 'calculates mid rate within personal allowance plus dividend allowance' do
      calculation = DividendTaxCalculation.new(600000, 1000000).calculate
      expect(calculation.remaining_personal_allowance).to be(657000)
      expect(calculation.taxable_basic).to eq(293000)
      expect(calculation.tax_basic).to eq(25637.5)    
    end

    it 'calculates the rate after personal allowance has been used' do
      calculation = DividendTaxCalculation.new(1257000, 1257000 + 50000).calculate
      expect(calculation.taxable_basic).to eq(1257000)
      expect(calculation.tax_basic).to eq(109987.5)
    end

  end

  context 'basic rate' do

    it 'calcuates zero rate' do 
      calculation = DividendTaxCalculation.new(10000000, 50000).calculate
      expect(calculation.taxable_basic).to eq(0)
      expect(calculation.tax_basic).to eq(0) 
    end

    it 'calculates mid rate' do
      calculation = DividendTaxCalculation.new(1257000, 2000000).calculate
      expect(calculation.taxable_basic).to eq(1950000)
      expect(calculation.tax_basic).to eq(170625)
    end

    it 'calcuates max rate' do
      calculation = DividendTaxCalculation.new(1257000, 10000000).calculate
      expect(calculation.taxable_basic).to eq(3720000)
      expect(calculation.tax_basic).to eq(325500)
    end

    it 'calculates dividend tax where salary in already in higher band' do
      calculation = DividendTaxCalculation.new(6000000, 10000000).calculate
      expect(calculation.taxable_basic).to eq(0)
      expect(calculation.tax_basic).to eq(0)
    end

  end

  context 'higher rate' do
    it 'calcuates zero rate when income is below threshold' do 
      calculation = DividendTaxCalculation.new(1000000, 50000).calculate
      expect(calculation.taxable_higher).to eq(0)
      expect(calculation.tax_higher).to eq(0)    
    end

    it 'calculates zero rate with basic tax' do
      calculation = DividendTaxCalculation.new(1257000, 2000000).calculate
      expect(calculation.taxable_basic).to eq(1950000)
      expect(calculation.tax_basic).to eq(170625)
      expect(calculation.taxable_higher).to eq(0)
      expect(calculation.tax_higher).to eq(0)
    end

    it 'calculates mid rate for higher rate for all dividends' do
      calculation = DividendTaxCalculation.new(1257000, 5796800).calculate
      expect(calculation.taxable_higher).to eq(2026800)
      expect(calculation.tax_higher).to eq(684045)    
    end

    it 'calculates max rate for higher for all dividends' do
      calculation = DividendTaxCalculation.new(1257000, 20000000).calculate
      expect(calculation.taxable_higher).to eq(7487000)
      expect(calculation.tax_higher).to eq(2526862.5)    
    end

    it 'calculates zero rate when salary is over additional threshold' do
      calculation = DividendTaxCalculation.new(20000000, 5000000).calculate
      expect(calculation.taxable_higher).to eq(0)
      expect(calculation.tax_higher).to eq(0)    
    end
  end

  context 'calculates additional dividend tax' do
    it 'calcuates zero rate when income is below threshold' do 
      calculation = DividendTaxCalculation.new(1000000, 50000).calculate
      expect(calculation.taxable_additional).to eq(0)
      expect(calculation.tax_additional).to eq(0)    
    end

    it 'calcuates zero rate when income is below additional threshold' do 
      calculation = DividendTaxCalculation.new(0, 12000000).calculate
      expect(calculation.taxable_additional).to eq(0)
      expect(calculation.tax_additional).to eq(0)    
    end

    it 'calculates additional rate for all dividends' do
      calculation = DividendTaxCalculation.new(0, 20000000).calculate
      expect(calculation.taxable_additional).to eq(7486000)
      expect(calculation.tax_additional).to eq(2945741)
    end

    it 'calculates additional rate for all dividends, salary in additional band' do
      calculation = DividendTaxCalculation.new(15000000, 1050000).calculate
      expect(calculation.taxable_additional).to eq(1000000)
      expect(calculation.tax_additional).to eq(393500)
    end
  end

end