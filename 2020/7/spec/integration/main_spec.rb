# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename).call }

  context 'when testing the test file' do
    let(:filename) { 'test_1.txt' }
    let(:result) do
      <<~RESULT
        containers: 4
        contents: 32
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
        containers: 257
        contents: 1038
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

end
