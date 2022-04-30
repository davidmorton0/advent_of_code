# frozen_string_literal: true

class Processor
  SKIP_DIAGONALS = false

  def initialize(data, size)
    @data = data
    @size = size

    raise 'No data provided' unless data&.any?
    raise 'Size cannot be nil' unless size
  end

  def call
    @vent_map = new_map
    process_data
    vent_map
  end

  private

  attr_reader :data, :size, :vent_map

  def process_data
    data.map { |item| process_item(item) }
  end

  def process_item(item)
    x_distance = item[:end][0] - item[:start][0]
    y_distance = item[:end][1] - item[:start][1]
    distance = [x_distance.abs, y_distance.abs].max

    x_polarity = polarity(x_distance)
    y_polarity = polarity(y_distance)

    return if SKIP_DIAGONALS && diagonal?(distance, x_polarity, y_polarity)

    add_lines(item, x_polarity, y_polarity, distance)
  end

  def add_lines(item, x_polarity, y_polarity, distance)
    (0..distance).to_a.each do |position|
      vent_map[item[:start][0] + (position * x_polarity)][item[:start][1] + (position * y_polarity)] += 1
    end
  end

  def new_map
    Array.new(size) { Array.new(size) { 0 } }
  end

  def diagonal?(distance, x_polarity, y_polarity)
    distance.positive? && x_polarity * y_polarity != 0
  end

  def polarity(distance)
    return 0 if distance.zero?
    return 1 if distance.positive?

    -1
  end
end
