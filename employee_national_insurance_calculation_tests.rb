require 'rspec'
require './employee_national_insurance_calculation'

RSpec.describe 'employee national insurance calculations' do
  it 'calculates zero rate' do
    calculation = EmployeeNationalInsuranceCalculation.new(0).calculate
    expect(calculation.rate).to eq(0.08)
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)

    calculation = EmployeeNationalInsuranceCalculation.new(1257600).calculate
    expect(calculation.taxable_income).to eq(0)
    expect(calculation.tax).to eq(0)
  end

  it 'calculates mid rate' do
    calculation = EmployeeNationalInsuranceCalculation.new(4026800).calculate
    expect(calculation.taxable_income).to eq(2769200)
    expect(calculation.tax).to eq(221536)    
  end

  it 'calculates max rate' do
    calculation = EmployeeNationalInsuranceCalculation.new(15026800).calculate
    expect(calculation.taxable_income).to eq(3769200)
    expect(calculation.tax).to eq(301536)        
  end
end