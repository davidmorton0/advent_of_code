# frozen_string_literal: true

class Processor

  def initialize(data)
    @data = data

    raise 'No data provided' unless data&.any?
  end

  def call
    process_data
  end

  private

  attr_reader :data, :key

  def process_data
    data.map do |seat_number|
      match_data = seat_number.match(/([BF]{7})([LR]{3})/)

      row = calculate_row(match_data[1])
      column = calculate_column(match_data[2])
      {
        row: row,
        column: column,
        seat_ID: row * 8 + column
      }
    end
  end

  def calculate_row(row_info)
    row_info.gsub('F', '0')
            .gsub('B', '1')
            .to_i(2)
  end

  def calculate_column(column_info)
    column_info.gsub('L', '0')
              .gsub('R', '1')
              .to_i(2)
  end

end
