input = 'input-sample.txt'
input = 'input.txt'

$rules = File.readlines(input).map(&:strip).map do |rule|
  case rule
  in /(\w+) is\ between (\w+) and (\w+)/
    ['between', $1, $2, $3]
  in /(\w+) is at (\+?\-?\d+),(\+?\-?\d+)/
    ['at', $1, [$2.to_i, $3.to_i]]
  in /(\w+) is (\+?\-?\d+),(\+?\-?\d+) from (\w+)/
    ['diff', $1, $4, [$2.to_i, $3.to_i]]
  end
end

locations = {}

loop do
  found = false

  $rules.each do |rule|
    case rule[0]
    in 'at'
      locations[rule[1]] = rule[2]
      $rules.delete(rule)

      found = true
    in 'diff'
      l1 = locations[rule[1]]
      l2 = locations[rule[2]]

      next if l1.nil? && l2.nil?

      if l1.nil? && l2
        locations[rule[1]] = [l2[0] + rule[3][0], l2[1] + rule[3][1]]
      elsif l1 && l2.nil?
        locations[rule[2]] = [l1[0] - rule[3][0], l1[1] - rule[3][1]]
      end

      $rules.delete(rule)
      found = true
    in 'between'
      l1 = locations[rule[1]]
      l2 = locations[rule[2]]
      l3 = locations[rule[3]]

      next if [l1, l2, l3].compact.size < 2

      if l1.nil?
        locations[rule[1]] = [(l2[0] + l3[0]) / 2, (l2[1] + l3[1]) / 2]
      elsif l2.nil?
        locations[rule[2]] = [l3[0] + (l3[0] - l1[0]) * 2, l3[1] + (l3[1] - l1[1]) * 2]
      elsif l3.nil?
        locations[rule[3]] = [l2[0] + (l2[0] - l1[0]) * 2, l2[1] + (l2[1] - l1[1]) * 2]
      end

      $rules.delete(rule)
      found = true
    end
  end

  break if !found || $rules.empty?
end

puts locations['SHOVEL'].join(',')
puts locations['X']

puts locations.size
puts $rules.size
