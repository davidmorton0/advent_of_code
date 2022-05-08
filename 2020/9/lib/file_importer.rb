# frozen_string_literal: true

class FileImporter
  FILENAME = 'test_1.txt'

  def initialize(filename: FILENAME, preamble_length:)
    @filename = filename
    @preamble_length = preamble_length
    exit_with('Filename cannot be nil') unless filename
    return if File.exist?("#{Dir.pwd}/input_files/#{filename}")

    exit_with("#{filename} - File not found in input_files directory")
  end

  def call
    import_data
    {
      preamble: numbers.take(preamble_length),
      body: numbers[preamble_length..]
    }
  end

  private

  attr_reader :filename, :numbers, :preamble_length

  def exit_with(message)
    puts message
    exit
  end

  def import_data
    @numbers = []
    File.foreach("#{Dir.pwd}/input_files/#{filename}") do |line|
      numbers << line.to_i
    end
  end
end
