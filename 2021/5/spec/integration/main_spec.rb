# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename).call }

  let(:filename) { 'input.txt' }
  let(:result) do
    <<~RESULT
      61 positions with 0 vents
      27 positions with 1 vents
      12 positions with 2 or more vents
    RESULT
  end

  before { stub_const('Main::SIZE', 10) }

  it 'outputs the scores' do
    expect { subject }.to output(result).to_stdout
  end
end
