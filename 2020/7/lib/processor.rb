# frozen_string_literal: true

require 'set'

class Processor

  def initialize(data, key)
    @data = data
    @key = key

    raise 'No data provided' unless data&.any?
  end

  def call
    {
      containers: find_containers,
      contents: contents
    }
  end

  private

  attr_reader :data, :key, :bag_count

  def contents
    @bag_count = 0

    add_bag_contents(key)
  end

  def add_bag_contents(bag_color)
    count = 0
    data[bag_color].each do |bags|
      count += bags[:number] + bags[:number] * add_bag_contents(bags[:color])
    end

    count
  end

  def find_containers
    containers = Hash.new { |h, k| h[k] = [] }

    data.map do |bag, contents|
      contents.each do |content|
        containers[content[:color]] << bag
      end
    end

    containers
    
    overall_containers = Set.new(containers[key])

    size = 0
    while overall_containers.size > size
      size = overall_containers.size
      overall_containers.each do |container|
        overall_containers += containers[container]
      end
    end

    overall_containers
  end
end
