# frozen_string_literal: true

class Processor

  def initialize(data)
    raise 'No data provided' unless data&.any?

    @data = data.sort
  end

  def call
    jolt_increases = process_data

    @combinations = Array.new(data.length) { 0 }
    combinations[0] = 1

    data.each_with_index do |output, index|
      [1, 2, 3].each do |n|
        check_number = output + n
        if data.include?(check_number)
          combination_index = data.index(check_number)
          combinations[combination_index] += combinations[index]
        end
      end
    end

    {
      increases: jolt_increases,
      combinations: combinations.last
    }
  end

  private

  attr_reader :data, :combinations

  def process_data
    add_initial_output
    add_final_output

    jolt_increases = { 1 => 0, 2 => 0, 3 => 0 }
    
    data.each_cons(2) do |outputs|
      increase = outputs[1] - outputs[0]
      jolt_increases[increase] += 1
    end

    jolt_increases
  end

  def add_initial_output
    data.unshift(0)
  end

  def add_final_output
    data << (data.max + 3)
  end
end
