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
    puts "increases: #{processed_data[:increases][1]} * #{processed_data[:increases][3]} = #{processed_data[:increases][1] * processed_data[:increases][3]}"
    puts "combinations: #{processed_data[:combinations]}"
  end

end
