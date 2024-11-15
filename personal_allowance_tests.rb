require 'rspec'
require './personal_allowance'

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
end