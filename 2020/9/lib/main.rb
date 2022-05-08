# frozen_string_literal: true

class Main

  KEY = 0

  def initialize(filename, preamble_length)
    @filename = filename
    @preamble_length = preamble_length
    set_dependencies
  end

  def call
    import_data
    process_data
    output_processed_data
  end

  private

  attr_reader :data, :filename, :processed_data, :file_importer, :outputer, :processor, :preamble_length

  def import_data
    @data = file_importer.new(filename: filename, preamble_length: preamble_length).call
  end

  def process_data
    @processed_data = processor.new(data, KEY).call
  end

  def output_processed_data
    outputer.new(processed_data).call
  end

  def set_dependencies
    @file_importer = FileImporter
    @outputer = Outputer
    @processor = Processor
  end
end
