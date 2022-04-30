#!/usr/bin/env ruby

@output = File.open('input.txt') do |file|
  file.readlines.map(&:to_i)
end

remaining_1 = 0
number_1 = 0
def check_output(&meth)
    @output.each do |number_1|
        remaining_1 = 2020 - number_1
        yield
    end 
end


meth = Proc.new { @output.each do |number_2|
        remaining = remaining_1 - number_2
        if @output.include?(remaining)
            puts number_1, number_2, remaining, number_1 * number_2 * remaining
        end
    end}

check_output(&meth)