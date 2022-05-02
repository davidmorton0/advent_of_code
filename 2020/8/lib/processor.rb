# frozen_string_literal: true

require 'set'

class Processor

  def initialize(data, key)
    @data = data
    @key = key

    raise 'No data provided' unless data&.any?
  end

  def call
    @number_of_lines = data.size
    result = nil

    Array(0..number_of_lines - 1).each do |line_number|
      @code_copy = data.dup

      if code_copy[line_number][0..2] == 'acc'
        next
      elsif code_copy[line_number][0..2] == 'jmp'
        code_copy[line_number] = 'nop' + code_copy[line_number][3..]
      elsif code_copy[line_number][0..2] == 'nop'
        code_copy[line_number] = 'jmp' + code_copy[line_number][3..]
      end

      result = { line_changed: line_number, accumulator: accumulator } if check_program
    end

    result
  end

  private

  attr_reader :data, :key, :current_line, :lines_read, :accumulator, :number_of_lines, :code_copy

  def check_program
    @current_line = 0
    @lines_read = []
    @accumulator = 0

    process_lines
  end

  def process_lines
    while !lines_read.include?(current_line)
      return true if current_line == number_of_lines

      process_line
    end

    return false
  end

  def process_line
    lines_read << current_line
    instruction, value = code_copy[current_line].split(' ')

    if instruction == 'nop'
      @current_line += 1
    elsif instruction == 'acc'
      @accumulator += value.to_i
      @current_line += 1
    elsif instruction == 'jmp'
      @current_line += value.to_i
    end
  end

end
