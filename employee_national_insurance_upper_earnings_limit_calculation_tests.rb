require 'rspec'
require './employee_national_insurance_upper_earnings_limit_calculation'

RSpec.describe 'higher tax calculations' do

  it 'calculates zero rate' do
    calculation = EmployeeNationalInsuranceUpperEarningsLimitCalculation.new(0).calculate
    expect(calculation.rate).to eq(0.02)
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = EmployeeNationalInsuranceUpperEarningsLimitCalculation.new(5026800).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)
  end

  it 'calculates rate' do
    calculation = EmployeeNationalInsuranceUpperEarningsLimitCalculation.new(15026800).calculate
    expect(calculation.taxable_income).to eq(10000000)
    expect(calculation.tax).to eq(200000)
  end

end