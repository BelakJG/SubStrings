def substrings(string, dictionary)
  dictionary.reduce(Hash.new(0)) do |count, word|
    if string.match(word)
      count[word] += 1
    end
    count
  end
end



dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
p substrings("below", dictionary)