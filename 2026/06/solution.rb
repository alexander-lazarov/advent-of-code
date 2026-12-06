$n = Hash.new { |h, k| h[k] = Set.new }

# input, target, constraints = 'input-sample.txt', 7, {
#   1 => [11, 20],
#   2 => [10, 22],
#   3 => [12, 20]
# }

input, target, constraints = 'input.txt', 2026, {
  1 => [47, 30],
  2 => [29, 59],
  3 => [56, 35]
}

File.readlines(input).each do |row|
  a, b = row.split('-')
  from = a.to_i

  b.split(',').map(&:to_i).each do |to|
    $n[from].add(to)
    $n[to].add(from)
  end
end

def bfs(start_node)
  distances = {start_node => 0}
  to_visit = [start_node]

  while !to_visit.empty?
    current = to_visit.shift

    ($n[current] - distances.keys).each do |n|
      to_visit.push n
      distances[n] = distances[current] + 1
    end
  end

  distances
end

vs = $n.keys.find_all { $n[it].size == 2 }

grid_size = Math.sqrt($n.size).to_i - 1
distances = vs.map { [it, bfs(it)] }.to_h

p(
  vs.
    map { distances[it].filter { _2 == grid_size }.map { it[0] } }.
    reduce(:&)[0]
)

well_formed = ([
  [0, 0],
  [0, 1],
  [1, 0],
  [1, 1]
].permutation.select do |order|
  mapping = order.zip(vs).to_h

  distances[mapping[[0, 0]]][mapping[[1, 1]]] == grid_size * 2
end)

well_formed.each do |order|
  mapping = order.zip(vs).to_h

  diff = constraints.map do |point, target_coords|
    d1 = distances[mapping[[0, 0]]][point]
    d2 = distances[mapping[[1, 0]]][point]
    d3 = distances[mapping[[0, 1]]][point]

    relative_y = ((d1 + d2) - grid_size) / 2
    relative_x = ((d1 + d3) - grid_size) / 2

    [target_coords[0] - relative_x, target_coords[1] - relative_y]
  end

  next unless diff.uniq.size == 1

  start_x, start_y = diff[0]

  d1 = distances[mapping[[0, 0]]][target]
  d2 = distances[mapping[[1, 0]]][target]
  d3 = distances[mapping[[0, 1]]][target]

  puts "#{start_x + ((d1 + d3) - grid_size) / 2},#{start_y + ((d1 + d2) - grid_size) / 2}"
end
