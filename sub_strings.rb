dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(input, dict)
  dict = dict.map(&:downcase)
  res = Hash.new(0)
  input.split(' ').each do |word|
    i = 0
    loop do
      break if i > word.size - 1
      j = i
      loop do
        break if j > word.size - 1
        if dict.include?(word[i..j].downcase)
          res[word[i..j].downcase] += 1
        end
        j += 1
      end
      i += 1
    end
  end
  return res
end

def substrings_optimized(input, dict)
  res = Hash.new(0)
  dict.each do |item|
    count = input.downcase.scan(item).count
    res[item] = count if count.positive?
  end
  res
end

puts substrings_optimized("below", dictionary)
puts substrings_optimized("Howdy partner, sit down! How's it going?", dictionary)
