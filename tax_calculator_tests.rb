require 'rspec'
require_relative 'tax_calculator'

RSpec.describe 'tax calculations' do
  context 'tax bands' do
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

    it 'calulates employers national insurance' do
      expect(employers_national_insurance(0)).to eq(0)
      expect(employers_national_insurance(909600)).to eq(0)
      expect(employers_national_insurance(10000000)).to eq(1254475)
    end

    it 'calculates corporation tax' do
      expect(corporation_tax(0)).to eq(0)
      expect(corporation_tax(2500000)).to eq(475000)
      expect(corporation_tax(5000000)).to eq(950000)
      expect(corporation_tax(10000000)).to eq(2275000)
      expect(corporation_tax(25000000)).to eq(6250000)
      expect(corporation_tax(50000000)).to eq(12500000)
    end

    it 'calcuates tax on dividends' do
      expect(dividends_tax(50000, 1257000)).to eq(0)
      expect(dividends_tax(100000, 1257000)).to eq(4375)
      expect(dividends_tax(100000, 1257000)).to eq(4375)
      expect(dividends_tax(150000, 5000000)).to eq(33750)
      expect(dividends_tax(150000, 20000000)).to eq(39350)
      expect(dividends_tax(10000000, 20000000)).to eq(3915325)
    end

    it 'calculates profit' do 
      expect(profit(10, 2, 2, 2)).to eq(4)
    end
  end
end