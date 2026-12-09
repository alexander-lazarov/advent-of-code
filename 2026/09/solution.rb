# input = 'input-sample.txt'
input = 'input.txt'

$grid = File.readlines(input).map(&:strip).map(&:chars)

$w = $grid[0].size
$h = $grid.size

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
  in nil | '#' | '.' then %i()
  in '|' then %i(u d)
  in '-' then %i(l r)
  in 'L' then %i(u r)
  in 'F' then %i(d r)
  in 'J' then %i(u l)
  in '7' then %i(d l)
  end
end

def score_board(board)
  score = 0

  board.each_with_index do |row, y|
    row.each_with_index do |c, x|
      next unless COSTS.key? c

      score += COSTS[c] * (1 + y + 1000 * x)
    end
  end

  score
end

def char_at(x, y) = ($grid.dig(y, x) unless x < 0 || y < 0)

loop do
  found = false

  (0...$h).each do |y|
    (0...$w).each do |x|
      next unless $grid[y][x] == '.'

      neighbours = {
        u: char_at(x, y - 1),
        d: char_at(x, y + 1),
        l: char_at(x - 1, y),
        r: char_at(x + 1, y),
      }

      possibilities = COSTS.keys.filter do |suggestion|
        %i(u l r d).all? do |dir|
          neighbour = neighbours[dir]
          opposite_dir = 
            case dir
            in :l then :r
            in :r then :l
            in :u then :d
            in :d then :u
            end

          if connection_dirs_of(suggestion).include?(dir)
            neighbour == '.' || connection_dirs_of(neighbour).include?(opposite_dir)
          else
            !connection_dirs_of(neighbour).include?(opposite_dir)
          end
        end
      end

      if possibilities.size == 1
        found = true
        $grid[y][x] = possibilities[0]
      end
    end
  end

  break unless found
end

p score_board($grid)
