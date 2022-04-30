require 'pry-byebug'

@height_map = []

File.foreach('9-input.txt') do |line|
  @height_map << line.chomp.split('').map(&:to_i)
end

@height = @height_map.length
@width = @height_map[0].length

@total = 0

def above?(x,y)
  return true if y == 0

  @height_map[y - 1][x] > @height_map[y][x]
end

def below?(x,y)
  return true if y == @height - 1

  @height_map[y + 1][x] > @height_map[y][x]
end

def left?(x,y)
  return true if x == 0

  @height_map[y][x - 1] > @height_map[y][x]
end

def right?(x,y)
  return true if x == @width - 1

  @height_map[y][x + 1] > @height_map[y][x]
end

@low_points = []

@height_map.each_with_index do |row, y|
  row.each_with_index do |location, x|
    if above?(x,y) && below?(x,y) && left?(x,y) && right?(x,y)
      @total += (@height_map[y][x] + 1) 
      @low_points << [x,y]
    end
  end
end

@basins = []

def in_basin?(x,y)
  @height_map[y][x] < 9
end

def search_point(low_point)
  x = low_point[0]
  y = low_point[1]
  new_points = []
  new_points << [x - 1, y] if x > 0 && in_basin?(x - 1, y)
  new_points << [x + 1, y] if x < @width - 1 && in_basin?(x + 1, y)
  new_points << [x, y - 1] if y > 0 && in_basin?(x , y - 1)
  new_points << [x, y + 1] if y < @height - 1 && in_basin?(x, y + 1)
  new_points
end

def find_basin(low_point)
  basin = [low_point]
  basin_size = 0
  while basin_size != basin.size
    basin_size = basin.size
    basin.each do |point|
      basin += search_point(point)
      basin.uniq!
    end
  end
  basin
end

@low_points.each do |low_point|
  basin = find_basin(low_point)
  @basins << basin
end

largest = @basins.map {|b| b.size }.sort.reverse.take(3)

puts largest[0] * largest[1] * largest[2]
