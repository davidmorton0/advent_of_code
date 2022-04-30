# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data, size).call }

  let(:data) { [{ start: [2, 2], end: [0, 0] }] }
  let(:expected_processed_data) do
    [
      [1, 0, 0, 0],
      [0, 1, 0, 0],
      [0, 0, 1, 0],
      [0, 0, 0, 0]
    ]
  end
  let(:size) { 4 }

  context 'when data is provided' do
    before { stub_const('Processor::SKIP_DIAGONALS', false) }

    context 'when diagonal line up-left' do
      it 'processes the data' do
        expect(subject).to eq expected_processed_data
      end
    end

    context 'when diagonal line up-right' do
      let(:data) { [{ start: [0, 2], end: [2, 0] }] }

      let(:expected_processed_data) do
        [
          [0, 0, 1, 0],
          [0, 1, 0, 0],
          [1, 0, 0, 0],
          [0, 0, 0, 0]
        ]
      end

      it 'processes the data' do
        expect(subject).to eq expected_processed_data
      end
    end

    context 'when diagonal line down-right' do
      let(:data) { [{ start: [0, 0], end: [2, 2] }] }

      let(:expected_processed_data) do
        [
          [1, 0, 0, 0],
          [0, 1, 0, 0],
          [0, 0, 1, 0],
          [0, 0, 0, 0]
        ]
      end

      it 'processes the data' do
        expect(subject).to eq expected_processed_data
      end
    end

    context 'when diagonal line down-left' do
      let(:data) { [{ start: [2, 0], end: [0, 2] }] }

      let(:expected_processed_data) do
        [
          [0, 0, 1, 0],
          [0, 1, 0, 0],
          [1, 0, 0, 0],
          [0, 0, 0, 0]
        ]
      end

      it 'processes the data' do
        expect(subject).to eq expected_processed_data
      end
    end
  end

  context 'when diagonals are skipped' do
    let(:expected_processed_data) do
      [
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0]
      ]
    end

    before { stub_const('Processor::SKIP_DIAGONALS', true) }

    it 'does not add points' do
      expect(subject).to eq expected_processed_data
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

  context 'when size is nil' do
    let(:size) { nil }

    it 'raises an error' do
      expect { subject }.to raise_error('Size cannot be nil')
    end
  end
end
