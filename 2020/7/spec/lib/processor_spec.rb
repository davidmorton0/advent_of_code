# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data, key).call }

  let(:key) { 'shiny gold' }

  let(:data) do
    {
      'light red' => [{ color: 'bright white', number: 1 }, { color: 'muted yellow', number: 2 }],
      'dark orange' => [{ color: 'bright white', number: 3 }, { color: 'muted yellow', number: 4 }],
      'bright white' => [{ color: 'shiny gold', number: 1 }],
      'muted yellow' => [{ color: 'shiny gold', number: 2 }, { color: 'faded blue', number: 9 }],
      'shiny gold' => [{ color: 'dark olive', number: 1 }, { color: 'vibrant plum', number: 2 }],
      'dark olive' => [{ color: 'faded blue', number: 3 }, { color: 'dotted black', number: 4 }],
      'vibrant plum' => [{ color: 'faded blue', number: 5 }, { color: 'dotted black', number: 6 }],
      'faded blue' => [],
      'dotted black' => []
    }
  end

  let(:result) do
    {
      containers: Set['light red', 'dark orange', 'bright white', 'muted yellow'],
      contents: 32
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
