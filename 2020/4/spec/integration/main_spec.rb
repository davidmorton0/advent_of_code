# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Main do
  subject { described_class.new(filename).call }

  context 'when testing the input file' do
    let(:filename) { 'input.txt' }
    let(:result) do
      <<~RESULT
        1
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

  context 'when testing valid passports' do
    let(:filename) { 'valid.txt' }
    let(:result) do
      <<~RESULT
        4
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

  context 'when testing invalid passports' do
    let(:filename) { 'invalid.txt' }
    let(:result) do
      <<~RESULT
        0
      RESULT
    end

    it 'outputs the scores' do
      expect { subject }.to output(result).to_stdout
    end
  end

end
