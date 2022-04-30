# frozen_string_literal: true

class FileImporter
  FILENAME = 'input.txt'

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
    file = File.open("#{Dir.pwd}/input_files/#{filename}")
    vents = []

    while (line = file.gets)
      vents << process_line(line)
    end

    file.close
    vents
  end

  def process_line(line)
    match = line.match(/(\d+),(\d+)\s->\s(\d+),(\d+)/)
    { start: [match[1].to_i, match[2].to_i], end: [match[3].to_i, match[4].to_i] }
  end
end
