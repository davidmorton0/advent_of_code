# frozen_string_literal: true

require 'spec_helper'

RSpec.describe FileImporter do
  subject { described_class.new(**params).call }

  let(:expected_data) do
    [
      { end: [5, 9], start: [0, 9] },
      { end: [0, 8], start: [8, 0] },
      { end: [3, 4], start: [9, 4] },
      { end: [2, 1], start: [2, 2] },
      { end: [7, 4], start: [7, 0] },
      { end: [2, 0], start: [6, 4] },
      { end: [2, 9], start: [0, 9] },
      { end: [1, 4], start: [3, 4] },
      { end: [8, 8], start: [0, 0] },
      { end: [8, 2], start: [5, 5] }
    ]
  end

  context 'when no file is given' do
    let(:params) { {} }

    it 'loads the default file' do
      expect(subject).to eq expected_data
    end
  end

  context 'when a file is given' do
    let(:params) { { filename: 'input.txt' } }

    it 'loads the file' do
      expect(subject).to eq expected_data
    end
  end

  context 'when the file does not exist', :aggregate_failures do
    let(:params) { { filename: 'not_a_file' } }

    it 'exits gracefully with an error message' do
      expect { subject }.to output(/not_a_file - File not found in input_files directory/).to_stdout
                                                                                          .and(raise_error(SystemExit))
    end
  end

  context 'when the filename is nil', :aggregate_failures do
    let(:params) { { filename: nil } }

    it 'exits gracefully with an error message' do
      # expect(Kernel).to receive(:exit)
      expect { subject }.to output(/Filename cannot be nil/).to_stdout
                                                            .and(raise_error(SystemExit))
    end
  end
end
