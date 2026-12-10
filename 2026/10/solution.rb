# input = 'input-sample.txt'
input = 'input.txt'

regions =
  File.
    read(input).
    split("\n\n").
    map do |region|
      region_lines = region.split("\n").map(&:chars).transpose.map(&:join)
      line_length = region_lines[0].size

      region_lines.join("\n").split('#' * line_length + "\n")[1..].map do |cage|
        cage.split("\n").map(&:chars)
      end
    end

def char_at(cage, x, y) = (cage.dig(y, x) if x >= 0 && y >= 0)

def eval_cage(cage)
  start_x, start_y = nil, nil

  cage.each_with_index do |row, y|
    row.each_with_index do |c, x|
      if c == '@'
        start_x, start_y = x, y
        break
      end
    end
  end

  to_visit = [{x: start_x, y: start_y, distance: 0}]
  visited = Set.new

  until to_visit.empty?
    current = to_visit.shift

    visited.add [current[:x], current[:y]]

    neighbours = [[0, 1], [0, -1], [-1, 0], [1, 0]].map do |dx, dy|
      nx, ny = current[:x] + dx, current[:y] + dy
      next nil if visited.include? [nx, ny]

      char = char_at(cage, nx, ny)

      if char == 'S'
        return current[:distance] + 1
      end

      next nil unless char == '.'

      {x: nx, y: ny, distance: current[:distance] + 1}
    end.compact

    neighbours.each { to_visit.push it }
  end

  raise "Path not found"
end


puts (regions.map { |r| r.sum { eval_cage(it) } }.reduce(:*))
