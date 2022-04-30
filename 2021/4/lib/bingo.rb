require 'import_data'
require 'calculate_board_score'
require 'output_board_data'

class Bingo

  def initialize(filename)
    @filename = filename
    @boards = []
    load_data

    self
  end

  def call
    calculate_board_scores
    output_score_data

    self
  end

  def output_scores
    puts "min = #{first_board}"
    puts "max = #{last_board}"
  end

  def first_board
    scores.map { |score| score[:position] }.min
  end

  def last_board
    scores.map { |score| score[:position] }.max
  end

  private

  attr_reader :numbers, :boards, :filename, :scores

  def load_data
    data = ImportData.new(filename: filename).call
    @numbers = data.numbers
    @boards = data.boards
  end

  def calculate_board_scores
    @scores = []
    boards.each do |board|
      board_result = CalculateBoardScore.new(board, numbers).call
      scores << { position: board_result.win_position, score: board_result.score }
    end
  end

  def output_score_data
    OutputBoardData.new(scores).call
  end
end