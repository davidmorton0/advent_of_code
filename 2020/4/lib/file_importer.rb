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
    file = File.read("#{Dir.pwd}/input_files/#{filename}")
               .split("\n\n")
    
    file.map do |passport|
      process_line(passport.split(/\s/))
    end
  end

  def process_line(passport_information)
    passport_hash = {}

    passport_information.each do |info|
      key, data = info.split(':')
      passport_hash[key] = data
    end

    passport_hash
  end
end
