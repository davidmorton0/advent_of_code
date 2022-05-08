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
    data[:body].select.with_index do |number, index|
      start = index
      finish = index + preamble_length
      previous_numbers = combined_numbers[start..finish]
      !check_number(number, previous_numbers)
    end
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

end
