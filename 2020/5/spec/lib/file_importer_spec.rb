# frozen_string_literal: true

require 'spec_helper'

RSpec.describe FileImporter do
  subject { described_class.new(**params).call }

  let(:result) do
    [
        {
          "ecl"=>"amb",
          "pid"=>"690616023",
          "byr"=>"1994",
          "iyr"=>"2014",
          "hgt"=>"172cm",
          "hcl"=>"#c0946f",
          "eyr"=>"2022"
        },
        {
          "eyr"=>"1980",
          "cid"=>"97",
          "hcl"=>"z",
          "ecl"=>"#102145",
          "iyr"=>"2011",
          "byr"=>"1945",
          "pid"=>"187cm",
          "hgt"=>"179in"
        }
      ]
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
