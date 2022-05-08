# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) do
    {
      problem_number: 127,
      lowest_in_range: 2,
      highest_in_range: 3
    }
  end

  let(:expected_response) do
    <<~MESSAGE
      problem number: 127
      encrytion weakness: 5
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

end
