# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) do
    [
      { row: 70, column: 7, seat_ID: 567 },
      { row: 14, column: 7, seat_ID: 119 },
      { row: 102, column: 4, seat_ID: 820 }
    ]
  end

  let(:expected_response) do
    <<~MESSAGE
      820
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

  it 'generates the seat list' do
    expect(subject.seat_list.count).to eq 128 * 8
  end

  it 'shows the missing seat' do
    expect(subject.missing_seats.count).to eq 128 * 8 - 3
  end
end
