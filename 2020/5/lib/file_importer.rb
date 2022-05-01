# frozen_string_literal: true

class FileImporter
  FILENAME = 'test_1.txt'

  def initialize(filename: FILENAME)
    @filename = filename
    exit_with('Filename cannot be nil') unless filename
    return if File.exist?("#{Dir.pwd}/input_files/#{filename}")

    exit_with("#{filename} - File not found in input_files directory")
  end

  def call
    import_data
  end

  private

  attr_reader :filename

  def exit_with(message)
    puts message
    exit
  end

  def import_data
    seat_numbers = []
    File.foreach("#{Dir.pwd}/input_files/#{filename}") do |line|
      seat_numbers << line.chomp
    end

    seat_numbers
  end
end
