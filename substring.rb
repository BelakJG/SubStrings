def substrings(string, dictionary)
  string_array = string.gsub(/[^a-zA-Z ]/, "").downcase.split(" ")
  dictionary.reduce(Hash.new(0)) do |count, dict_word|
    string_array.each do |array_word|
      if array_word.match(dict_word)
        count[dict_word] += 1
      end
    end
    count
  end
end



dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
p substrings("Howdy partner, sit down! How's it going?", dictionary)