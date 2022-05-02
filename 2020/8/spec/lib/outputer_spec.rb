# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) do
    {
      line_changed: 7,
      accumulator: 8
    }
  end

  let(:expected_response) do
    <<~MESSAGE
      line_changed: 7
      accumulator: 8
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

end
