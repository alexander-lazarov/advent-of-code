# input = 'input-sample.txt'
input = 'input.txt'

trees = Set.new

File.readlines(input).each_with_index do |row, i|
  row.chars.each_with_index do |ch, j|
    trees.add([i, j]) if ch == '#'
  end
end

def diff(t1, t2) = [t1[0] - t2[0], t1[1] - t2[1]]

p(trees.to_a.combination(2).count do |t1, t2|
  dx, dy = diff(t1, t2)

  dx.zero? && trees.include?([t1[0] + dy, t1[1]]) && trees.include?([t2[0] + dy, t2[1]])
end)

p (trees.to_a.combination(2).count do |t1, t2|
  dx, dy = diff(t1, t2)

  trees.include?([t1[0] + dy, t1[1] - dx]) && trees.include?([t2[0] + dy, t2[1] - dx])
end) / 2
