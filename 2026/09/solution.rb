# input = 'input-sample.txt'
input = 'input.txt'

$grid = File.readlines(input).map(&:strip).map(&:chars)

COSTS = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}

def connection_dirs_of(c)
  case c
  in nil | '#' | '.' then %i[]
  in '|' then %i[u d]
  in '-' then %i[l r]
  in 'L' then %i[u r]
  in 'F' then %i[d r]
  in 'J' then %i[u l]
  in '7' then %i[d l]
  end
end

def score_board(board)
  board.each_with_index.sum do |row, y|
    row.each_with_index.sum { (COSTS[_1] || 0) * (1 + y + 1000 * _2) }
  end
end

def clone_grid(grid) = grid.map(&:dup)

def neighbours_of(grid, x, y)
  {
    u: char_at(grid, x, y - 1),
    d: char_at(grid, x, y + 1),
    l: char_at(grid, x - 1, y),
    r: char_at(grid, x + 1, y)
  }
end

def opposite_of(dir)
  case dir
  in :l then :r
  in :r then :l
  in :u then :d
  in :d then :u
  end
end

def possible_wires_for(grid, x, y)
  COSTS.keys.filter do |suggestion|
    neighbours_of(grid, x, y).all? do |dir, neighbour|
      opposite_dir = opposite_of(dir)

      if connection_dirs_of(suggestion).include?(dir)
        neighbour == '.' || connection_dirs_of(neighbour).include?(opposite_dir)
      else
        !connection_dirs_of(neighbour).include?(opposite_dir)
      end
    end
  end
end

def char_at(board, x, y) = (board.dig(y, x) unless x.negative? || y.negative?)

def in_local_cycle?(grid, x, y)
  current = [x, y]
  previous = nil
  visited = Set.new

  loop do
    if visited.include? current
      target = grid.flatten.count { it != '#' }
      return visited.size < target
    end

    visited.add(current)

    x, y = current
    return false if grid[y][x] == '.'

    neighbours = { u: [x, y - 1], d: [x, y + 1], l: [x - 1, y], r: [x + 1, y] }.
      filter { |dir, point| connection_dirs_of(grid[y][x]).include?(dir) && point != previous }.
      values

    return false if neighbours.size == 0

    previous, current = current, neighbours.first
  end
end


def trivial_fill(input)
  grid = clone_grid input

  loop do
    found = false

    grid.each_with_index do |row, y|
      row.each_with_index do |c, x|
        next unless c == '.'

        possibilities = possible_wires_for(grid, x, y)
        return false if possibilities.empty?

        if possibilities.size == 1
          found = true
          grid[y][x] = possibilities.first
          return false if in_local_cycle?(grid, x, y)
        end
      end
    end

    break unless found
  end

  grid
end

$grid = trivial_fill($grid)

p score_board($grid)

def fill_board(input)
  to_fill = nil

  input.each_with_index do |row, y|
    row.each_with_index do |c, x|
      next unless c == '.'

      to_fill = [x, y]
    end
  end

  return input unless to_fill

  x, y = to_fill

  possibilities = possible_wires_for(input, x, y)

  return false if possibilities.empty?

  possibilities.each do |c|
    grid = clone_grid input
    grid[y][x] = c
    autofilled = trivial_fill(grid)
    next unless autofilled

    next if in_local_cycle?(autofilled, x, y)

    result = fill_board(autofilled)
    return result if result
  end

  return false
end

puts score_board(fill_board($grid))
