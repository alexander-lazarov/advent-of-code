require 'z3'

# input = 'input-sample.txt'
input = 'input.txt'

lines = File.readlines(input)

accs = Hash.new { |h, k| h[k] = Z3.Int("ACC_#{k}") }

solver = Z3::Solver.new

lines.each_with_index do |line, i|
  words = line.split(' ')

  if words.size == 5
    if words.last == 'acc'
      solver.assert accs[i + 1] == words[2].to_i - accs[i]
    else
      solver.assert accs[i + 1] == accs[i] + words[4].to_i
    end
  else
    condition = words[7] == '<' ? accs[i] < words[8].to_i : accs[i] > words[8].to_i

    solver.assert(
      accs[i + 1] ==
        if words[2] == 'acc'
          condition.ite(accs[i] + words[4].to_i, accs[i])
        else
          condition.ite(words[2].to_i - accs[i], accs[i])
        end
    )
  end
end

# solver.assert(accs[0] == 2026)
#
# solver.satisfiable?
# model = solver.model
#
# (0..(lines.size)).each do |i|
#   puts "ACC_#{i} = #{model[accs[i]]}"
# end
#
# puts model[accs[lines.size]]

solver.assert(accs[lines.size] == 2026)

values = []

while solver.satisfiable?
  model = solver.model
  values << model[accs[0]]
  solver.assert(accs[0] != values.last)

  puts "new value: #{values.last}"
end

puts values.count


