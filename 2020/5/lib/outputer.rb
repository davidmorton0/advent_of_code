# frozen_string_literal: true

class Outputer
  def initialize(processed_data)
    @processed_data = processed_data
  end

  def call
    output_processed_data
  end

  def seat_list
    Array(0..127).map do |row|
      Array(0..7).map do |column|
        { row: row, column: column, seat_ID: row * 8 + column }
      end
    end.flatten
  end

  def central_seats
    seat_list.reject { |seat| seat[:row] == 0 || seat[:row] == 127 }
  end

  def missing_seats
    central_seats - processed_data
  end

  private

  attr_reader :processed_data

  def output_processed_data
    puts processed_data.map { |seat_info| seat_info[:seat_ID] }.max
    puts missing_seats
  end

end
