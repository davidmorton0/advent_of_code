# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) do
    {
      increases: {
        1 => 7,
        2 => 0,
        3 => 5
      },
      combinations: 8
    }
  end

  let(:expected_response) do
    <<~MESSAGE
      increases: 7 * 5 = 35
      combinations: 8
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

end
