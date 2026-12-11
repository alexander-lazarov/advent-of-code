input = 'input-sample.txt'
# input = 'input.txt'

require "pqueue"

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

def cage_start(cage)
  cage.each_with_index do |row, y|
    row.each_with_index do |c, x|
      return [x, y] if c == '@'
    end
  end
end

def eval_cage(cage)
  start_x, start_y = cage_start(cage)

  eval_cage2(cage, start_x, start_y)
end

def eval_cage2(cage, start_x, start_y)
  to_visit = [{x: start_x, y: start_y, distance: 0}]

  until to_visit.empty?
    current = to_visit.shift

    return current[:distance] if char_at(cage, current[:x], current[:y]) == 'S'

    [[0, 1], [0, -1], [-1, 0], [1, 0]].map do |dx, dy|
      nx, ny = current[:x] + dx, current[:y] + dy
      next if current[:last_x] == nx && current[:last_y] == ny

      char = char_at(cage, nx, ny)

      if char == 'S'
        return current[:distance] + 1
      end

      next nil unless char == '.' || char == '@'

      to_visit.push({x: nx, y: ny, distance: current[:distance] + 1, last_x: current[:x], last_y: current[:y]})
    end
  end
end

def eval_region(region)
  # to_visit = [
  #   {
  #     positions: region.map { cage_start(it) },
  #     distance: 0,
  #     score: 0,
  #   }
  # ]
  to_visit = PQueue.new { |a, b| a[:score] + a[:distance] < b[:score] + b[:distance] }
  to_visit.push ( {positions: region.map { cage_start(it) }, distance: 0, score: 999999999999} )

  visited = Set.new

  until to_visit.empty?
    current = to_visit.pop

    next if visited.include? current[:positions].flatten
    visited.add current[:positions].flatten

    return current[:distance] if current[:positions].map.with_index.all? { |(cx, cy), i| char_at(region[i], cx, cy) == 'S' }

    [[0, 1], [0, -1], [-1, 0], [1, 0]].map do |dx, dy|
      new_positions = current[:positions].map.with_index do |(cx, cy), i|
        next_char = char_at(region[i], cx + dx, cy + dy)

        if ['.', '@', 'S'].include? next_char
          [cx + dx, cy + dy]
        else
          [cx, cy]
        end
      end

      new_positions
    end.each do |next_positions|
      next if visited.include? next_positions.flatten

      max_score = next_positions.map.with_index { |(cx, cy), i| eval_cage2(region[i], cx, cy) }.max

      to_visit.push({
        positions: next_positions,
        distance: current[:distance] + 1,
        score: max_score
      })
    end
  end

  raise 'Path not found for region'
end

puts (regions.map { |r| r.sum { eval_cage(it) } }.reduce(:*))
puts (regions.map do |r|
  result = eval_region(r)
  puts "Region result #{result}"

  result
end.reduce(:*))
# puts eval_region(regions[2])
