# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Processor do
  subject { described_class.new(data).call }

  let(:data) do
    [
        {
          "ecl"=>"amb",
          "pid"=>"690616023",
          "byr"=>"1994",
          "iyr"=>"2014",
          "hgt"=>"172cm",
          "hcl"=>"#c0946f",
          "eyr"=>"2022"
        }
      ]
  end

  context 'when data is provided' do
    it 'processes the data' do
      expect(subject).to eq 1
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

  context 'when all data is valid' do
    let(:data) do
      [
          {
            "ecl"=>ecl,
            "pid"=>pid,
            "byr"=>byr,
            "iyr"=>iyr,
            "hgt"=>hgt,
            "hcl"=>hcl,
            "eyr"=>eyr
          }
        ]
    end

    let(:ecl) { 'amb' }
    let(:pid) { '000000001' }
    let(:byr) { '2002' }
    let(:iyr) { '2020' }
    let(:hgt) { '193cm' }
    let(:hcl) { '#123abc' }
    let(:eyr) { '2030' }

    it 'is valid' do
      expect(subject).to eq 1
    end

    context 'when ecl is invalid' do
      let(:ecl) { 'wat' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when pid is invalid' do
      let(:pid) { '00000000' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when eyr is invalid' do
      let(:eyr) { '1972' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when eyr is invalid' do
      let(:byr) { '2003' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when iyr is invalid' do
      let(:iyr) { '2021' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when hcl is invalid' do
      let(:hcl) { '123abc' }

      it 'is invalid' do
        expect(subject).to eq 0
      end
    end

    context 'when validating hgt' do
      context 'when hgt is inches' do
        let(:hgt) { '60in' }
  
        it 'is valid' do
          expect(subject).to eq 1
        end
      end

      context 'when hgt is invalid' do
        let(:hgt) { '190in' }
  
        it 'is invalid' do
          expect(subject).to eq 0
        end
      end
    end


  end
end
