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
    puts "problem number: #{processed_data[:problem_number]}"
    puts "encrytion weakness: #{processed_data[:lowest_in_range] + processed_data[:highest_in_range]}"
  end

end
