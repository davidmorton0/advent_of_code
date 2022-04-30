class OutputBoardData

  def initialize(scores)
    @scores = scores

    self
  end

  def call
    output_scores

    self
  end

  private

  attr_reader :scores

  def output_scores
    puts "min = #{first_board}"
    puts "max = #{last_board}"
  end

  def first_board
    score_list.min
  end

  def last_board
    score_list.max
  end

  def score_list
    @score_list ||= scores.map { |score| score[:position] }
  end
end