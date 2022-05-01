#!/usr/bin/env ruby
# frozen_string_literal: true

require 'pry-byebug'

class Processor
  def initialize(slope_x, slope_y)
    @slope_x = slope_x
    @slope_y = slope_y
    @map = []
    File.foreach('input.txt') do |line|
      map << line.chomp
    end
    @map_width = map[0].length
    @map_height = map.length
  end

  def call
    x_position = 0
    y_position = 0

    tree_count = 0

    while y_position < map_height
      if map[y_position][converted_x_position(x_position)] == '#'
        tree_count += 1
      end

      x_position += slope_x
      y_position += slope_y
    end

    tree_count
  end

  attr_reader :map, :map_width, :map_height, :slope_x, :slope_y

  def converted_x_position(x_position)
    x_position % map_width
  end
end

slopes = [[1,1], [3,1], [5,1], [7,1], [1,2]]

tree_counts = slopes.map do |slope|
  Processor.new(*slope).call
end

puts tree_counts.reduce { |total, tree_count| total * tree_count }