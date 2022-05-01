# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Outputer do
  subject { described_class.new(processed_data) }

  let(:processed_data) { [Set['a', 'b', 'c'], Set['a', 'b', 'c'], Set['a', 'b', 'c'], Set['a'], Set['b']] }

  let(:expected_response) do
    <<~MESSAGE
      11
    MESSAGE
  end

  it 'outputs the processed_data' do
    expect { subject.call }.to output(expected_response).to_stdout
  end

end
