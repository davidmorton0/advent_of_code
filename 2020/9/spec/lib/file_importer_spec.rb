# frozen_string_literal: true

require 'spec_helper'

RSpec.describe FileImporter do
  subject { described_class.new(**params).call }
  
  let(:params) { { filename: filename, preamble_length: preamble_length } }
  let(:preamble_length) { 5 }

  let(:result) do
    {
      preamble: [35, 20, 15, 25, 47],
      body: [40, 62, 55, 65, 95, 102, 117, 150, 182, 127, 219, 299, 277, 309, 576]
    }
  end

  context 'when no file is given' do
    let(:params) { { preamble_length: preamble_length } }

    it 'loads the default file' do
      expect(subject).to eq result
    end
  end

  context 'when a file is given' do
    let(:filename) { 'test_1.txt' }

    it 'loads the file' do
      expect(subject).to eq result
    end
  end

  context 'when the file does not exist', :aggregate_failures do
    let(:filename) { 'not_a_file' }

    it 'exits gracefully with an error message' do
      expect { subject }.to output(/File not found in input_files directory/).to_stdout
      .and(raise_error(SystemExit))
    end
  end

  context 'when the filename is nil', :aggregate_failures do
    let(:filename) { nil }

    it 'exits gracefully with an error message' do
      expect { subject }.to output(/Filename cannot be nil/).to_stdout
      .and(raise_error(SystemExit))
    end
  end
end
