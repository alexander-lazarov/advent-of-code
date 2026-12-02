program = File.read('input.txt').strip.chars.map { 'roygbv'.chars.find_index it }

def eval_program(program) = [0, *program].each_cons(2).sum { _1 < _2 ? _2 - _1 : 6 - (_1 - _2) }

puts eval_program(program)
puts eval_program(program.map { it == 0 ? 7 : it }.sort.reverse.map { it == 7 ? 0 : it })
