# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data).call }

  let(:data) { [16, 10, 15, 5, 1, 11, 7, 19, 6, 12, 4] }

  let(:result) do
    {
      increases: {
        1 => 7,
        2 => 0,
        3 => 5
      },
      combinations: 8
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
