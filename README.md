# Ruby Array Internals Reimplementation

A ZeroCourse project for Course 2.1: Linear Data Structures (Week 2).

## What You'll Build

Implement a `MyArray` class — a dynamic array backed by a fixed-size store that you manage manually. You'll handle resizing (doubling capacity when full), element shifting for insert/delete operations, and negative index support. This is how real dynamic arrays (like Ruby's `Array`, Python's `list`, and Java's `ArrayList`) work under the hood.

| Method | Description |
|--------|-------------|
| `initialize(capacity: 4)` | Create backing store with given capacity |
| `push(value)` / `<<` | Append element, resize if full |
| `pop` | Remove and return last element |
| `unshift(value)` | Prepend element, shift others right |
| `shift` | Remove and return first element |
| `[](index)` | Read element at index (supports negative) |
| `[]=(index, value)` | Write element at index |
| `insert(index, value)` | Insert at position, shift right |
| `delete_at(index)` | Remove at position, shift left |
| `length` / `size` | Number of elements |
| `empty?` | True if no elements |
| `include?(value)` | Linear search for value |
| `each` | Yield each element, return self |
| `map` | New MyArray with transformed elements |
| `select` | New MyArray with filtered elements |
| `capacity` | Current backing store size |
| `resize_count` | Number of times backing store was resized |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/my_array.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `initialize`, `push`, `length`, and `empty?` — they're the foundation.
- `[]` and `[]=` come next — most other methods rely on index access.
- For resizing, create a new backing store with double the capacity, copy elements over, and increment `@resize_count`.
- Negative indices count from the end: index `-1` is the last element. Convert them to positive with `index += @length`.
- `unshift` and `insert` need to shift elements right to make room. `shift` and `delete_at` shift elements left to fill the gap.
- `map` and `select` should create a new `MyArray` and use your `each` method.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "push"        # Run only push tests
```
