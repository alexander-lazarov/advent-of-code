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

%i(ul ur ll lr).permutation.each do |order|
  mapping = order.zip(vs).to_h

  grid_starts = constraints.map do |point, (target_x, target_y)|
    d_from = %i(ul ur ll).map { [it, distances[mapping[it]][point]] }.to_h

    relative_x = ((d_from[:ul] + d_from[:ll]) - grid_size) / 2
    relative_y = ((d_from[:ul] + d_from[:ur]) - grid_size) / 2

    [target_x - relative_x, target_y - relative_y]
  end

  next unless grid_starts.uniq.size == 1

  d_from = %i(ul ur ll).map { [it, distances[mapping[it]][target]] }.to_h

  puts [
    grid_starts[0][0] + ((d_from[:ul] + d_from[:ll]) - grid_size) / 2,
    grid_starts[0][1] + ((d_from[:ul] + d_from[:ll]) - grid_size) / 2
  ].join(',')
end
