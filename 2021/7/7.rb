#!/usr/bin/env ruby
# frozen_string_literal: true

require 'pry-byebug'

FILENAME = '7-input.txt'

file = File.open("#{Dir.pwd}/#{FILENAME}")

positions = file.gets.split(',').map(&:to_i)

file.close

max = positions.max
min = positions.min

def pascal_triangle(max)
  values = []
  n = 0
  (0..max).to_a.each do |m|
    n += m
    values << n
  end
  values
end

PASCAL_TRIANGLE = pascal_triangle(max)

fuel_needed = []
results = (min..max).to_a.map do |position|
  #[positions.map { |p| (p - position).abs }.sum, position]
  [positions.map { |p| PASCAL_TRIANGLE[(p - position).abs] }.sum, position]
end

puts results.sort.first

puts 342730
puts 92335207