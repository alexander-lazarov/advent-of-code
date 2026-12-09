input = 'input-sample.txt'
# input = 'input.txt'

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

CONNECTIONS = {
  nil => %i(),
  '#' => %i(),
  '|' => %i(u d),
  '-' => %i(l r),
  '.' => %i(u d l r),
  'L' => %i(u r),
  'F' => %i(d r),
  'J' => %i(u l),
  '7' => %i(d l),

}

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

$grid.each { puts it.join }

def char_at(x, y)
  return nil if x < 0 || x >= $w
  return nil if y < 0 || y >= $h
  $grid[y][x]
end

puts "=" * 8

loop do
  found = false

  (0...$h).each do |y|
    (0...$w).each do |x|
      next unless $grid[y][x] == '.'

      top = CONNECTIONS[char_at(y - 1, x)]
      bottom = CONNECTIONS[char_at(y + 1, x)]
      left = CONNECTIONS[char_at(y, x - 1)]
      right = CONNECTIONS[char_at(y, x + 1)]


      includes = [
        bottom.include?(:u),
        top.include?(:d),
        left.include?(:r),
        right.include?(:l),
      ]

      pp [bottom, top, left, right] if x == 0 && y == 0
      pp includes if x == 0 && y == 0

      char =
        case includes
        in false, false, true, true then '-'
        in false, true, false, true then 'L'
        in false, true, true, false then 'J'
        in true, false, false, true then 'F'
        in true, false, true, false then '7'
        in true, true, false, false then '|'
        else
          nil
        end

      next unless char

      found = true
      $grid[y][x] = char
    end
  end

  break unless found
end

$grid.each { puts it.join }

p score_board($grid)
