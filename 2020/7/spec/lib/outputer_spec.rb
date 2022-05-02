# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) do
    {
      containers: Set['light red', 'dark orange', 'bright white', 'muted yellow'],
      contents: 32
    }
  end

  let(:expected_response) do
    <<~MESSAGE
      containers: 4
      contents: 32
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

end
