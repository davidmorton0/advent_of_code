# frozen_string_literal: true

require 'set'

class Processor

  def initialize(data, key)
    @data = data
    @key = key

    raise 'No data provided' if data.nil? || data[:preamble].nil? || data[:body].nil?

    @preamble_length = data[:preamble].length
  end

  def call
    range = find_range
    {
      problem_number: invalid_number,
      lowest_in_range: range.min,
      highest_in_range: range.max
    }
  end

  private

  attr_reader :data, :key, :preamble_length

  def combined_numbers
    @combined_numbers ||= data[:preamble] + data[:body]
  end

  def check_number(number, previous_numbers)
    previous_numbers.combination(2)
                    .any? { |pair| pair.sum == number }
  end

  def invalid_number
    @invalid_number ||= data[:body].select.with_index do |number, index|
      start = index
      finish = index + preamble_length
      previous_numbers = combined_numbers[start..finish]
      !check_number(number, previous_numbers)
    end.first
  end

  def find_range
    max_number_index = combined_numbers.length - 1

    Array(0..max_number_index).each do |index|
      range_size = 1
      while (index + range_size) <= max_number_index && combined_numbers[index..index + range_size].sum < invalid_number do
        range_size += 1
      end
      return combined_numbers[index..index + range_size] if combined_numbers[index..index + range_size].sum == invalid_number
    end
  end

end
