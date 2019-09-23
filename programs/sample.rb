## each_hash_array method
class Array
  def each_hash_array2(keys)
    self.each do |hash|
      if hash.is_a?(Hash)
        yield keys.map { |key| hash[key] }
      else
        raise 'receiver is not an array of hash'
      end
    end
  end
end

# use case
parameters = {
  array: [
    { a: 1, b: 2, c: 3 },
    { a: 10, b: 20, c: 30 },
    { a: 100, b: 200, c: 300 },
  ]
}
parameter[:array].each_hash_array2([:a, :b, :c]) do |a, b, c|
  puts a
  puts b
  puts c
end
