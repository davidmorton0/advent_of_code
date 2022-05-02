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
    bag_information
  end

  private

  attr_reader :filename, :bag_information

  def exit_with(message)
    puts message
    exit
  end

  def import_data
    @bag_information = {}
    File.foreach("#{Dir.pwd}/input_files/#{filename}") do |line|
      line.chomp!
      info = line.split(/ bags contain |\, /)

      if info[1] == 'no other bags.'
        @bag_information[info[0]] = []
      else
        @bag_information[info[0]] = []

        info[1..].each do |match|
          bag_info = match.match(/(\d+) ([a-z\s]+) bag/)
          @bag_information[info[0]] << { number: bag_info[1].to_i, color: bag_info[2] }
        end
      end
    end
  end
end
