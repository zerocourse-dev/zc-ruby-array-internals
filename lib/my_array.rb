# frozen_string_literal: true

# Ruby Array Internals Reimplementation
#
# Implement a dynamic array backed by a fixed-size store.
# The array should automatically resize (doubling capacity) when full.
#
# Suggested implementation order:
# 1. initialize, push, length, empty? — get the basics working
# 2. [], []= — index-based access
# 3. pop, capacity, resize_count — removal and introspection
# 4. unshift, shift — front operations with element shifting
# 5. insert, delete_at — arbitrary position operations
# 6. include?, each — search and iteration
# 7. map, select — higher-order methods using each

class MyArray
  # Creates a new MyArray with the given initial capacity.
  # The backing store is a fixed-size Ruby Array filled with nil.
  #
  # @param capacity [Integer] initial size of the backing store (default: 4)
  # @raise [ArgumentError] if capacity is not a positive integer
  #
  # @example
  #   arr = MyArray.new          # capacity 4, length 0
  #   arr = MyArray.new(capacity: 8)  # capacity 8, length 0
  def initialize(capacity: 4)
    raise NotImplementedError, "Implement initialize"
  end

  # Appends a value to the end of the array.
  # Resizes the backing store (doubling capacity) if full.
  # Returns self to allow chaining.
  #
  # @param value [Object] the value to append
  # @return [MyArray] self
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2)  # => MyArray [1, 2]
  def push(value)
    raise NotImplementedError, "Implement push"
  end

  alias << push

  # Removes and returns the last element.
  # Returns nil if the array is empty.
  #
  # @return [Object, nil] the removed element, or nil if empty
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2)
  #   arr.pop  # => 2
  #   arr.pop  # => 1
  #   arr.pop  # => nil
  def pop
    raise NotImplementedError, "Implement pop"
  end

  # Prepends a value to the beginning of the array.
  # Shifts all existing elements one position to the right.
  # Resizes if the backing store is full.
  # Returns self to allow chaining.
  #
  # @param value [Object] the value to prepend
  # @return [MyArray] self
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(2).push(3)
  #   arr.unshift(1)  # => MyArray [1, 2, 3]
  def unshift(value)
    raise NotImplementedError, "Implement unshift"
  end

  # Removes and returns the first element.
  # Shifts all remaining elements one position to the left.
  # Returns nil if the array is empty.
  #
  # @return [Object, nil] the removed element, or nil if empty
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3)
  #   arr.shift  # => 1 (array is now [2, 3])
  def shift
    raise NotImplementedError, "Implement shift"
  end

  # Returns the element at the given index.
  # Supports negative indices (counting from the end).
  # Returns nil if the index is out of bounds.
  #
  # @param index [Integer] the position to read from
  # @return [Object, nil] the element, or nil if out of bounds
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(10).push(20).push(30)
  #   arr[0]   # => 10
  #   arr[-1]  # => 30
  #   arr[5]   # => nil
  def [](index)
    raise NotImplementedError, "Implement []"
  end

  # Sets the element at the given index.
  # Supports negative indices.
  # Raises IndexError if the index is out of bounds.
  #
  # @param index [Integer] the position to write to
  # @param value [Object] the value to set
  # @return [Object] the value that was set
  # @raise [IndexError] if the index is out of bounds
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(10).push(20)
  #   arr[0] = 99   # => 99 (array is now [99, 20])
  #   arr[5] = 100  # => IndexError
  def []=(index, value)
    raise NotImplementedError, "Implement []="
  end

  # Inserts a value at the given index, shifting elements to the right.
  # Resizes if the backing store is full.
  # Raises IndexError if index is negative or greater than length.
  #
  # @param index [Integer] the position to insert at (0..length)
  # @param value [Object] the value to insert
  # @return [MyArray] self
  # @raise [IndexError] if index is out of valid range
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(3)
  #   arr.insert(1, 2)  # => MyArray [1, 2, 3]
  def insert(index, value)
    raise NotImplementedError, "Implement insert"
  end

  # Removes and returns the element at the given index.
  # Shifts elements to the left to fill the gap.
  # Returns nil if the index is out of bounds.
  # Supports negative indices.
  #
  # @param index [Integer] the position to remove from
  # @return [Object, nil] the removed element, or nil if out of bounds
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3)
  #   arr.delete_at(1)  # => 2 (array is now [1, 3])
  #   arr.delete_at(5)  # => nil
  def delete_at(index)
    raise NotImplementedError, "Implement delete_at"
  end

  # Returns the number of elements in the array.
  #
  # @return [Integer] the element count
  def length
    raise NotImplementedError, "Implement length"
  end

  alias size length

  # Returns true if the array contains no elements.
  #
  # @return [Boolean] true if length is 0
  def empty?
    raise NotImplementedError, "Implement empty?"
  end

  # Returns true if the array contains the given value.
  # Uses == for comparison.
  #
  # @param value [Object] the value to search for
  # @return [Boolean] true if found
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3)
  #   arr.include?(2)  # => true
  #   arr.include?(5)  # => false
  def include?(value)
    raise NotImplementedError, "Implement include?"
  end

  # Yields each element to the block.
  # Returns self.
  #
  # @yield [Object] each element in order
  # @return [MyArray] self
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3)
  #   arr.each { |x| puts x }  # prints 1, 2, 3
  def each(&block)
    raise NotImplementedError, "Implement each"
  end

  # Returns a new MyArray with the results of running the block on each element.
  #
  # @yield [Object] each element
  # @return [MyArray] a new MyArray with transformed elements
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3)
  #   arr.map { |x| x * 2 }  # => MyArray [2, 4, 6]
  def map(&block)
    raise NotImplementedError, "Implement map"
  end

  # Returns a new MyArray containing only elements for which the block returns true.
  #
  # @yield [Object] each element
  # @return [MyArray] a new MyArray with filtered elements
  #
  # @example
  #   arr = MyArray.new
  #   arr.push(1).push(2).push(3).push(4)
  #   arr.select { |x| x.even? }  # => MyArray [2, 4]
  def select(&block)
    raise NotImplementedError, "Implement select"
  end

  # Returns the current capacity of the backing store.
  #
  # @return [Integer] the capacity
  def capacity
    raise NotImplementedError, "Implement capacity"
  end

  # Returns the number of times the backing store has been resized.
  #
  # @return [Integer] the resize count
  def resize_count
    raise NotImplementedError, "Implement resize_count"
  end
end
