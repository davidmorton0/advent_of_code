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

  attr_reader :data

  def process_data
    # data.map do |answers|
    #   Set.new(answers.map { |answer| answer.split('') }.flatten)
    # end
    data.map do |answers|
      answers.inject(Array('a'..'z')) { |combined_answers, answer_set| combined_answers & answer_set.split('')  }
    end
  end
end
