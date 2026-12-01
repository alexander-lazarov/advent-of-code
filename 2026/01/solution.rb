# input = 'input-sample.txt'
input = 'input.txt'

lines = File.readlines(input).map(&:to_i)

tallies = lines.tally

puts tallies.to_h.sort_by { -it[1] }.take(3).map { it[0] }.reduce(:*)
puts tallies.to_h.sort_by { it[1] }.take(3).map { it[0] }.reduce(:*)
