# input = 'input-sample.txt'
input = 'input.txt'

$n = Hash.new { |h, k| h[k] = Set.new }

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

p(
  $n.
    keys.
    find_all { $n[it].size == 2 }.
    map { bfs(it).filter { _2 == (Math.sqrt($n.size) - 1) }.map { it[0] } }.
    reduce(:&)[0]
)
