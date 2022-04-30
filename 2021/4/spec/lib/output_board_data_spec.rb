require 'spec_helper'

RSpec.describe OutputBoardData do
  subject { described_class.new(scores) }

  let(:scores) do
    [
      { position: 4, score: 20 },
      { position: 7, score: 30 },
      { position: 1, score: 40 },
      { position: 32, score: 50 }
    ]
  end

  it 'outputs the scores' do
    expect { subject.call }.to output("min = 1\nmax = 32\n").to_stdout
  end
end