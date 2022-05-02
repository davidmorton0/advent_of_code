# frozen_string_literal: true

require 'spec_helper'

RSpec.describe FileImporter do
  subject { described_class.new(**params).call }

  let(:result) do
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

  context 'when no file is given' do
    let(:params) { {} }

    it 'loads the default file' do
      expect(subject).to eq result
    end
  end

  context 'when a file is given' do
    let(:params) { { filename: 'test_1.txt' } }

    it 'loads the file' do
      expect(subject).to eq result
    end
  end

  context 'when the file does not exist', :aggregate_failures do
    let(:params) { { filename: 'not_a_file' } }

    it 'exits gracefully with an error message' do
      expect { subject }.to output(/File not found in input_files directory/).to_stdout
      .and(raise_error(SystemExit))
    end
  end

  context 'when the filename is nil', :aggregate_failures do
    let(:params) { { filename: nil } }

    it 'exits gracefully with an error message' do
      expect { subject }.to output(/Filename cannot be nil/).to_stdout
      .and(raise_error(SystemExit))
    end
  end
end
