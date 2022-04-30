require 'import_data'

class CalculateBoardScore

  def initialize(board, numbers)
    @board = board
    @numbers = numbers

    self
  end

  def call
    find_win_position
    calculate_board_score

    self
  end

  attr_reader :score, :win_position

  private

  attr_reader :board, :numbers

  def calculate_board_score
    called_numbers = numbers.slice(..win_position)
    uncalled_numbers = numbers - called_numbers

    @score = uncalled_numbers.sum * numbers[win_position]
  end

  def calculate_row_win_position(row)
    row.map { |number| numbers.find_index(number) }.max
  end

  def find_win_position
    @win_position ||= (board.map { |row| calculate_row_win_position(row) } +
      board.transpose.map { |row| calculate_row_win_position(row) }).min
  end
end