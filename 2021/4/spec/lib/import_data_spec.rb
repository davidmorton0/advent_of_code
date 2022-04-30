require 'spec_helper'

RSpec.describe ImportData do
  subject { described_class.new.call }

  before do
    stub_const('ImportData::FILENAME', 'input.txt')
  end

  it 'loads the numbers' do
    numbers = subject.numbers

    expect(numbers.length).to eq(100)
    expect(numbers.first).to eq(23)
    expect(numbers.last).to eq(31)
  end

  it 'loads a board' do
    expect(subject.boards.first).to eq [
      [67, 97, 50, 51, 1],
      [47, 15, 77, 31, 66],
      [24, 14, 55, 70, 52],
      [76, 46, 19, 32, 73],
      [34, 22, 54, 75, 17]
    ]
  end

  it 'loads all the boards' do
    expect(subject.boards.length).to eq 100
  end
end