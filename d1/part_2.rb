# --- Day 1: Dusty Shed ---
# Part Two

input_path = File.join(__dir__, 'input.txt')
groups = File.read(input_path).split("\n")

ids = Hash.new(0)
groups.each { |g| ids[g.to_i] += 1 }

bottom_3 = ids.min_by(3) { |_, v| v }

product = bottom_3.map(&:first).reduce(:*)
p product
