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
    puts "#{positions_with(0)} positions with 0 vents"
    puts "#{positions_with(1)} positions with 1 vents"
    puts "#{positions_with_more_than(1)} positions with 2 or more vents"
  end

  def positions_with(count)
    processed_data.flatten.select { |position| position == count }.count
  end

  def positions_with_more_than(count)
    processed_data.flatten.select { |position| position > count }.count
  end
end
