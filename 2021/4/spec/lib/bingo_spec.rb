require 'spec_helper'

RSpec.describe Bingo do
  subject { described_class.new('input.txt').call }

  it 'outputs the scores' do
    expect { subject }.to output("min = 31\nmax = 91\n").to_stdout
  end
end