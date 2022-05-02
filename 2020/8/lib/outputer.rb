# frozen_string_literal: true

class Outputer
  def initialize(processed_data)
    @processed_data = processed_data
  end

  def call
    output_processed_data
  end

  private

  attr_reader :processed_data

  def output_processed_data
    puts 'line_changed: ' + processed_data[:line_changed].to_s
    puts 'accumulator: ' + processed_data[:accumulator].to_s
  end

end
