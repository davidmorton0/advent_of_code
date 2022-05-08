# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename, preamble_length).call }

  context 'when testing the test file' do
    let(:filename) { 'test_1.txt' }
    let(:preamble_length) { 5 }

    let(:result) do
      <<~RESULT
        problem number: 127
        encrytion weakness: 62
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end


  context 'when testing the input file' do
    let(:filename) { 'input.txt' }
    let(:preamble_length) { 25 }

    let(:result) do
      <<~RESULT
        problem number: 530627549
        encrytion weakness: 77730285
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

end
