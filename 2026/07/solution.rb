require 'z3'

# input = 'input-sample.txt'
input = 'input.txt'

solver = Z3::Solver.new

x_points = Hash.new { |h, k| h[k] = Z3.Real("#{k}_x") }
y_points = Hash.new { |h, k| h[k] = Z3.Real("#{k}_y") }

File.readlines(input).map(&:strip).map do |rule|
  case rule
  in /(\w+) is\ between (\w+) and (\w+)/
    solver.assert x_points[$1] == (x_points[$2] + x_points[$3]) / 2
    solver.assert y_points[$1] == (y_points[$2] + y_points[$3]) / 2
  in /(\w+) is at (\+?\-?\d+),(\+?\-?\d+)/
    solver.assert x_points[$1] == $2.to_i
    solver.assert y_points[$1] == $3.to_i
  in /(\w+) is (\+?\-?\d+),(\+?\-?\d+) from (\w+)/
    solver.assert x_points[$1] == x_points[$4] + $2.to_i
    solver.assert y_points[$1] == y_points[$4] + $3.to_i
  end
end

solver.satisfiable?

model = solver.model

puts "#{model[x_points['SHOVEL']]},#{model[y_points['SHOVEL']]}"
puts "#{model[x_points['X']]},#{model[y_points['X']]}"

