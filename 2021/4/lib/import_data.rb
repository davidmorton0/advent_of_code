class ImportData

  FILENAME = '4-input.txt'
  BOARD_ROWS = 5
  NUMBER_OF_BOARDS = 100

  def initialize(filename: FILENAME)
    @filename = filename
    @boards = []

    self
  end

  def call
    @file = File.open("#{Dir.pwd}/#{filename}")
    load_numbers
    load_boards

    self
  end

  attr_reader :numbers, :boards

  private

  attr_reader :filename, :file

  def load_numbers
    @numbers = file.gets.chomp.split(',').map(&:to_i)
  end

  def load_boards
    NUMBER_OF_BOARDS.times { load_board }
  end

  def load_board
    board = []

    file.gets
    BOARD_ROWS.times do
      row = file.gets.chomp.split(' ').map(&:to_i)
      board << row
    end
    @boards << board
  end
end