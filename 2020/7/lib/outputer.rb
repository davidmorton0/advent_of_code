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
    puts 'containers: ' + processed_data[:containers].count.to_s
    puts 'contents: ' + processed_data[:contents].to_s
  end

end
