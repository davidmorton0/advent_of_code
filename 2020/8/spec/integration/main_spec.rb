# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename).call }

  context 'when testing the test file' do
    let(:filename) { 'test_1.txt' }
    let(:result) do
      <<~MESSAGE
        line_changed: 7
        accumulator: 8
      MESSAGE
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end


  context 'when testing the input file' do
    let(:filename) { 'input.txt' }
    let(:result) do
      <<~RESULT
        line_changed: 277
        accumulator: 1303
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

end
