# --- Day 1: Dusty Shed ---
# Part One

input_path = File.join(__dir__, 'input.txt')
groups = File.read(input_path).split("\n")

ids = Hash.new(0)
groups.each { |g| ids[g.to_i] += 1 }

top_3 = ids.max_by(3) { |_, v| v }

product = top_3.map(&:first).reduce(:*)
p product
