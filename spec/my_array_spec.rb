# frozen_string_literal: true

RSpec.describe MyArray do
  # ── Initialization ──

  describe "#initialize" do
    it "creates an empty array with default capacity 4" do
      arr = MyArray.new
      expect(arr.length).to eq(0)
      expect(arr.capacity).to eq(4)
    end

    it "accepts a custom capacity" do
      arr = MyArray.new(capacity: 16)
      expect(arr.capacity).to eq(16)
    end

    it "raises ArgumentError for non-positive capacity" do
      expect { MyArray.new(capacity: 0) }.to raise_error(ArgumentError)
      expect { MyArray.new(capacity: -1) }.to raise_error(ArgumentError)
    end
  end

  # ── Push and Pop ──

  describe "#push" do
    it "appends elements and increases length" do
      arr = MyArray.new
      arr.push(10)
      arr.push(20)
      expect(arr.length).to eq(2)
      expect(arr[0]).to eq(10)
      expect(arr[1]).to eq(20)
    end

    it "returns self for chaining" do
      arr = MyArray.new
      result = arr.push(1)
      expect(result).to be(arr)
    end

    it "works with the << alias" do
      arr = MyArray.new
      arr << 42
      expect(arr[0]).to eq(42)
      expect(arr.length).to eq(1)
    end
  end

  describe "#pop" do
    it "removes and returns the last element" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.pop).to eq(3)
      expect(arr.length).to eq(2)
    end

    it "returns nil when empty" do
      arr = MyArray.new
      expect(arr.pop).to be_nil
    end
  end

  # ── Unshift and Shift ──

  describe "#unshift" do
    it "prepends an element and shifts others right" do
      arr = MyArray.new
      arr.push(2).push(3)
      arr.unshift(1)
      expect(arr[0]).to eq(1)
      expect(arr[1]).to eq(2)
      expect(arr[2]).to eq(3)
      expect(arr.length).to eq(3)
    end

    it "returns self for chaining" do
      arr = MyArray.new
      expect(arr.unshift(1)).to be(arr)
    end
  end

  describe "#shift" do
    it "removes and returns the first element" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.shift).to eq(1)
      expect(arr.length).to eq(2)
      expect(arr[0]).to eq(2)
    end

    it "returns nil when empty" do
      arr = MyArray.new
      expect(arr.shift).to be_nil
    end
  end

  # ── Index Access ──

  describe "#[]" do
    let(:arr) do
      a = MyArray.new
      a.push(10).push(20).push(30)
      a
    end

    it "returns the element at a positive index" do
      expect(arr[0]).to eq(10)
      expect(arr[1]).to eq(20)
      expect(arr[2]).to eq(30)
    end

    it "supports negative indices" do
      expect(arr[-1]).to eq(30)
      expect(arr[-2]).to eq(20)
      expect(arr[-3]).to eq(10)
    end

    it "returns nil for out-of-bounds indices" do
      expect(arr[3]).to be_nil
      expect(arr[100]).to be_nil
      expect(arr[-4]).to be_nil
    end
  end

  describe "#[]=" do
    it "sets the value at a valid index" do
      arr = MyArray.new
      arr.push(10).push(20)
      arr[0] = 99
      expect(arr[0]).to eq(99)
    end

    it "supports negative indices" do
      arr = MyArray.new
      arr.push(10).push(20)
      arr[-1] = 99
      expect(arr[1]).to eq(99)
    end

    it "raises IndexError for out-of-bounds index" do
      arr = MyArray.new
      arr.push(10)
      expect { arr[5] = 99 }.to raise_error(IndexError)
      expect { arr[-2] = 99 }.to raise_error(IndexError)
    end
  end

  # ── Insert and Delete ──

  describe "#insert" do
    it "inserts at the beginning" do
      arr = MyArray.new
      arr.push(2).push(3)
      arr.insert(0, 1)
      expect(arr[0]).to eq(1)
      expect(arr[1]).to eq(2)
      expect(arr[2]).to eq(3)
    end

    it "inserts in the middle" do
      arr = MyArray.new
      arr.push(1).push(3)
      arr.insert(1, 2)
      expect(arr[0]).to eq(1)
      expect(arr[1]).to eq(2)
      expect(arr[2]).to eq(3)
    end

    it "inserts at the end (same as push)" do
      arr = MyArray.new
      arr.push(1).push(2)
      arr.insert(2, 3)
      expect(arr[2]).to eq(3)
      expect(arr.length).to eq(3)
    end

    it "raises IndexError for invalid index" do
      arr = MyArray.new
      arr.push(1)
      expect { arr.insert(-1, 99) }.to raise_error(IndexError)
      expect { arr.insert(5, 99) }.to raise_error(IndexError)
    end

    it "returns self for chaining" do
      arr = MyArray.new
      expect(arr.insert(0, 1)).to be(arr)
    end
  end

  describe "#delete_at" do
    it "removes the element at the given index and shifts left" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.delete_at(1)).to eq(2)
      expect(arr.length).to eq(2)
      expect(arr[0]).to eq(1)
      expect(arr[1]).to eq(3)
    end

    it "supports negative indices" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.delete_at(-1)).to eq(3)
      expect(arr.length).to eq(2)
    end

    it "returns nil for out-of-bounds index" do
      arr = MyArray.new
      arr.push(1)
      expect(arr.delete_at(5)).to be_nil
      expect(arr.delete_at(-2)).to be_nil
    end
  end

  # ── Resizing ──

  describe "dynamic resizing" do
    it "doubles capacity when the backing store is full" do
      arr = MyArray.new(capacity: 2)
      arr.push(1).push(2)
      expect(arr.capacity).to eq(2)
      arr.push(3)
      expect(arr.capacity).to eq(4)
    end

    it "tracks the number of resizes" do
      arr = MyArray.new(capacity: 2)
      expect(arr.resize_count).to eq(0)
      arr.push(1).push(2)
      expect(arr.resize_count).to eq(0)
      arr.push(3) # triggers resize 2 -> 4
      expect(arr.resize_count).to eq(1)
      arr.push(4).push(5) # triggers resize 4 -> 8
      expect(arr.resize_count).to eq(2)
    end

    it "preserves elements after resize" do
      arr = MyArray.new(capacity: 2)
      arr.push(1).push(2).push(3).push(4).push(5)
      expect(arr[0]).to eq(1)
      expect(arr[4]).to eq(5)
      expect(arr.length).to eq(5)
    end

    it "resizes when unshift fills the backing store" do
      arr = MyArray.new(capacity: 2)
      arr.push(2).push(3)
      arr.unshift(1) # triggers resize
      expect(arr.capacity).to eq(4)
      expect(arr[0]).to eq(1)
      expect(arr[1]).to eq(2)
      expect(arr[2]).to eq(3)
    end
  end

  # ── Empty and Include ──

  describe "#empty?" do
    it "returns true for a new array" do
      expect(MyArray.new.empty?).to be true
    end

    it "returns false after pushing an element" do
      arr = MyArray.new
      arr.push(1)
      expect(arr.empty?).to be false
    end
  end

  describe "#include?" do
    it "returns true if the value exists" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.include?(2)).to be true
    end

    it "returns false if the value does not exist" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      expect(arr.include?(5)).to be false
    end

    it "returns false for an empty array" do
      expect(MyArray.new.include?(1)).to be false
    end
  end

  # ── Iterators ──

  describe "#each" do
    it "yields each element in order" do
      arr = MyArray.new
      arr.push(10).push(20).push(30)
      collected = []
      arr.each { |x| collected << x }
      expect(collected).to eq([10, 20, 30])
    end

    it "returns self" do
      arr = MyArray.new
      arr.push(1)
      expect(arr.each { |x| x }).to be(arr)
    end
  end

  describe "#map" do
    it "returns a new MyArray with transformed elements" do
      arr = MyArray.new
      arr.push(1).push(2).push(3)
      result = arr.map { |x| x * 10 }
      expect(result).to be_a(MyArray)
      expect(result[0]).to eq(10)
      expect(result[1]).to eq(20)
      expect(result[2]).to eq(30)
      expect(result.length).to eq(3)
    end
  end

  describe "#select" do
    it "returns a new MyArray with matching elements" do
      arr = MyArray.new
      arr.push(1).push(2).push(3).push(4).push(5)
      result = arr.select { |x| x.odd? }
      expect(result).to be_a(MyArray)
      expect(result.length).to eq(3)
      expect(result[0]).to eq(1)
      expect(result[1]).to eq(3)
      expect(result[2]).to eq(5)
    end
  end
end
