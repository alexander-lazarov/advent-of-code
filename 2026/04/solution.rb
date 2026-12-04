# input = 'input-sample.txt'
input = 'input.txt'

lines = File.readlines(input).map(&:strip).map(&:chars)

def score(line)
  1.upto(line.length).find do |l|
    line.each_slice(l).to_a.combination(2).all? do |p1, p2|
      p1.zip(p2).all? { _1 == _2 || _1 == '?' || _2 == '?' || _2.nil? }
    end
  end
end

puts lines.sum { score(it) }
puts score(lines.reduce(:concat))
