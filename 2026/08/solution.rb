# input = 'input-sample.txt'
# input = 'input-sample2.txt'
input = 'input.txt'

lines = File.readlines(input).map(&:strip)

$seed = lines[0].split(' ')[1]
start = lines[1].split(':')[1].to_i
length = lines[2].split(':')[1].to_i

def char_at(pos)
  return $seed[pos] if pos < $seed.length

  current = $seed.size
  step = 1

  loop do
    current += step

    return char_at(step + current - pos - 2) if current > pos

    step += 1
  end
end

puts ((start - 1)...(start + length - 1)).map { char_at(it) }.join
start += 100000000000000
puts ((start - 1)...(start + length - 1)).map { char_at(it) }.join
