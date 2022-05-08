# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data, key).call }

  let(:key) { 0 }

  let(:data) do
    {
      preamble: [35, 20, 15, 25, 47],
      body: [40, 62, 55, 65, 95, 102, 117, 150, 182, 127, 219, 299, 277, 309, 576]
    }
  end

  let(:result) do
    {
      problem_number: 127,
      lowest_in_range: 15,
      highest_in_range: 47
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
    let(:data) { {} }

    it 'raises an error' do
      expect { subject }.to raise_error('No data provided')
    end
  end
end
