# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename).call }

  context 'when testing the test file' do
    let(:filename) { 'test_1.txt' }
    let(:result) do
      <<~RESULT
        increases: 7 * 5 = 35
        combinations: 8
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

  context 'when testing test file 2' do
    let(:filename) { 'test_2.txt' }
    let(:result) do
      <<~RESULT
        increases: 22 * 10 = 220
        combinations: 19208
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end


  context 'when testing the input file' do
    let(:filename) { 'input.txt' }
    let(:result) do
      <<~RESULT
        increases: 73 * 34 = 2482
        combinations: 96717311574016
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

end
