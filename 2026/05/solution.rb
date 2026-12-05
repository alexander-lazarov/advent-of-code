# input = 'input-sample.txt'
input = 'input.txt'

buttons = File.readlines(input)[0].split(' ')

uniques = Set.new [0]

def eval_keystroke(current, button)
  result =
    case button
    in /\[\*(\d)\]/ then (current * $1.to_i).to_s
    in /\[\/(\d)\]/ then (current / $1.to_i).to_s
    in /\[(\d)\]/ then "#{current}#{$1}"
    in /\[(\d)\->(\d)\]/ then current.to_s.gsub($1, $2)
    in '[oct]' then current.to_s(8)
    in '[bksp]' then current.to_s[..-2]
    end

  result.size < 5 ? result.to_i : current
end

(1..).each do |round|
  current_round = Set.new

  buttons.each do |button|
    uniques.each { current_round.add eval_keystroke(it, button) }
  end

  break if (current_round - uniques).empty?

  uniques.merge(current_round)

  puts uniques.sum if round == 3
end

puts uniques.sum
