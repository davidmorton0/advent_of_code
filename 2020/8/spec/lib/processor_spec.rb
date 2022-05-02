# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data, key).call }

  let(:key) { 'none' }

  let(:data) do
    [
      'nop +0',
      'acc +1',
      'jmp +4',
      'acc +3',
      'jmp -3',
      'acc -99',
      'acc +1',
      'jmp -4',
      'acc +6'
    ]
  end

  let(:result) do
    {
      line_changed: 7,
      accumulator: 8
    }
  end

  context 'when data is provided' do
    it 'processes the data' do
      expect(subject).to eq result
    end
  end

  context 'when data is nil' do
    let(:data) { nil }

    it 'raises an error' do
      expect { subject }.to raise_error('No data provided')
    end
  end

  context 'when data is empty' do
    let(:data) { [] }

    it 'raises an error' do
      expect { subject }.to raise_error('No data provided')
    end
  end
end
