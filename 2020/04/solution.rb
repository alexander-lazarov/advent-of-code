input = File.read("input.txt")

# input = "eyr:1972 cid:100
# hcl:#18171d ecl:amb hgt:170 pid:186cm iyr:2018 byr:1926

# iyr:2019
# hcl:#602927 eyr:1967 hgt:170cm
# ecl:grn pid:012533040 byr:1946

# hcl:dab227 iyr:2012
# ecl:brn hgt:182cm pid:021572410 eyr:2020 byr:1992 cid:277

# hgt:59cm ecl:zzz
# eyr:2038 hcl:74454a iyr:2023
# pid:3556412378 byr:2007"

# input = "pid:087499704 hgt:74in ecl:grn iyr:2012 eyr:2030 byr:1980
# hcl:#623a2f

# eyr:2029 ecl:blu cid:129 byr:1989
# iyr:2014 pid:896056539 hcl:#a97842 hgt:165cm

# hcl:#888785
# hgt:164cm byr:2001 iyr:2015 cid:88
# pid:545766238 ecl:hzl
# eyr:2022

# iyr:2010 hgt:158cm hcl:#b6652a ecl:blu byr:1944 eyr:2021 pid:093154719"


class Passport
  REQUIRED_FIELDS = %w[byr iyr eyr hgt hcl ecl pid]

  def initialize(data)
    data_pairs = data.split("\n").map do |line|
      line.split(' ')
    end.flatten.map { |pair| pair.split(':') }

    @data = Hash[ *data_pairs.flatten ]
  end

  def valid_1?
    REQUIRED_FIELDS.count do |f|
      @data.key?(f)
    end == 7
  end

  def valid_2?
    [
      valid_byr?,
      valid_iyr?,
      valid_eyr?,
      valid_hgt?,
      valid_hcl?,
      valid_ecl?,
      valid_pid?
    ].all?
  end

  def byr
    @data['byr']
  end

  def valid_byr?
    year = byr.to_s.to_i

    year.to_s == byr &&
      1920 <= year &&
      year <= 2002
  end

  def iyr
    @data['iyr']
  end

  def valid_iyr?
    year = iyr.to_s.to_i

    year.to_s == iyr &&
      2010 <= year &&
      year <= 2020
  end

  def eyr
    @data['eyr']
  end

  def valid_eyr?
    year = eyr.to_s.to_i

    year.to_s == eyr &&
      2020 <= year &&
      year <= 2030
  end

  def hgt
    @data['hgt']
  end

  def valid_hgt?
    data = hgt.to_s.match(/^([0-9][0-9]*)(in|cm)$/)

    return false unless data
    l = data[1].to_i

    case data[2]
    when 'cm'
      150 <= l && l <= 193
    when 'in'
      59 <= l && l <= 76
    else
      false
    end
  end

  def hcl
    @data['hcl']
  end

  def valid_hcl?
    hcl.to_s.match(/^#[0-9a-f]{6}$/)
  end

  def ecl
    @data['ecl']
  end

  def valid_ecl?
    %w[amb blu brn gry grn hzl oth].include?(ecl)
  end

  def pid
    @data['pid']
  end

  def valid_pid?
    pid.to_s.match(/^[0-9]{9}$/)
  end
end

passports = input.split("\n\n").map { |p| Passport.new(p) }
puts passports.count(&:valid_1?)
puts passports.count(&:valid_2?)

# passports.each do |p|
#   next if p.valid_2?

#   %w[byr iyr eyr hgt hcl ecl pid].each do |f|
#     next if p.send("valid_#{f}?")

#     puts "#{f} = #{p.send(f)}"
#   end

#   puts "------"
# end

