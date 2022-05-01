# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data).call }

  let(:data) do
    [
      'BFFFBBFRRR',
      'FFFBBBFRRR',
      'BBFFBBFRLL'
    ]
  end

  let(:result) do
    [
      { row: 70, column: 7, seat_ID: 567 },
      { row: 14, column: 7, seat_ID: 119 },
      { row: 102, column: 4, seat_ID: 820 }
    ]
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
