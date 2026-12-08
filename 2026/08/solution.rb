# input = 'input-sample.txt'
# input = 'input-sample2.txt'
input = 'input.txt'

lines = File.readlines(input).map(&:strip)

seed = lines[0].split(' ')[1]
start = lines[1].split(':')[1].to_i
length = lines[2].split(':')[1].to_i

step = 1

loop do
  to_copy = seed[(step - 1)...(step - 1 + step)]

  seed = "#{seed}#{to_copy.reverse}"

  step += 1

  break if seed.length > start + length + 1
end

puts seed[(start - 1)...(start + length - 1)]
