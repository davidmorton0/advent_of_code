# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data).call }

  let(:data) { [%w[abc], %w[a b c], %w[ab ac], %w[a a a a], %w[b]] }

  let(:result_1) { [Set['a', 'b', 'c'], Set['a', 'b', 'c'], Set['a', 'b', 'c'], Set['a'], Set['b']] }
  let(:result) { [%w[a b c], [], %w[a], %w[a], %w[b]] }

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
