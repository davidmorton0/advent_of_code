# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data).call }

  let(:processed_data) do
    [
      [0, 2, 1, 0],
      [1, 1, 2, 0],
      [1, 3, 0, 0],
      [0, 0, 0, 2]
    ]
  end

  let(:expected_response) do
    <<~MESSAGE
      8 positions with 0 vents
      4 positions with 1 vents
      4 positions with 2 or more vents
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject }.to output(expected_response).to_stdout
  end
end
