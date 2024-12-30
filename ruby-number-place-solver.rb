class NumberPlaceSolver
  def initialize(board)
    @board = board
  end

  def solve
    solve_number_place
  end

  def print_board
    puts "-------------------------"
    @board.each_with_index do |row, idx|
      row.each_with_index do |n, i|
        print "| " if i % 3 == 0
        print n.zero? ? '_ ' : "#{n} "
        print "|" if i == 8
      end
      puts ""
      puts "-------------------------" if idx % 3 == 2
    end
  end

  private

  def solve_number_place
    row, col = find_empty_cell
    return true if row.nil?

    (1..9).each do |num|
      if valid?(row, col, num)
        @board[row][col] = num
        return true if solve_number_place
        @board[row][col] = 0
      end
    end
    false
  end

  def find_empty_cell
    @board.each_with_index do |row, i|
      row.each_with_index do |num, j|
        return [i, j] if num.zero?
      end
    end
    nil
  end

  def valid?(row, col, num)
    return false if @board[row].include?(num)
    return false if @board.any? { |r| r[col] == num }

    start_row = row / 3 * 3
    start_col = col / 3 * 3
    (start_row...start_row + 3).each do |i|
      (start_col...start_col + 3).each do |j|
        return false if @board[i][j] == num
      end
    end

    true
  end
end

problem1 = [
  [0, 0, 0, 0, 0, 0, 6, 0, 0],
  [0, 0, 2, 7, 0, 0, 0, 9, 0],
  [0, 0, 9, 5, 0, 0, 3, 0, 1],
  [0, 0, 0, 0, 1, 7, 0, 0, 0],
  [0, 8, 1, 0, 3, 5, 0, 0, 0],
  [0, 2, 3, 0, 0, 0, 8, 1, 0],
  [0, 0, 0, 6, 4, 0, 1, 7, 0],
  [3, 4, 0, 9, 7, 0, 0, 0, 0],
  [6, 1, 0, 0, 0, 0, 0, 0, 0],
]

problem2 = [
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [1, 0, 0, 7, 0, 0, 4, 0, 0],
  [2, 3, 0, 8, 9, 0, 5, 6, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [4, 0, 0, 1, 0, 0, 7, 0, 0],
  [5, 6, 0, 2, 3, 0, 8, 9, 0],
  [0, 0, 0, 0, 0, 0, 6, 0, 0],
  [7, 0, 0, 4, 0, 0, 2, 5, 0],
  [8, 9, 0, 5, 6, 0, 3, 4, 7],
]

problem3 = [
  [0, 0, 7, 2, 0, 0, 0, 0, 0],
  [0, 9, 0, 0, 3, 0, 0, 0, 4],
  [0, 8, 0, 0, 9, 0, 0, 2, 0],
  [0, 0, 3, 8, 0, 0, 0, 9, 0],
  [6, 0, 0, 0, 0, 0, 0, 0, 5],
  [0, 4, 0, 0, 0, 6, 8, 0, 0],
  [0, 6, 0, 0, 2, 0, 0, 5, 0],
  [7, 0, 0, 0, 6, 0, 0, 8, 0],
  [0, 0, 0, 0, 0, 4, 2, 0, 0],
]

problem4 = [
  [0, 0, 7, 2, 0, 0, 0, 0, 0],
  [0, 9, 5, 6, 3, 0, 0, 0, 4],
  [0, 8, 6, 4, 9, 0, 0, 2, 3],
  [0, 0, 3, 8, 0, 0, 0, 9, 1],
  [6, 0, 0, 0, 0, 0, 0, 0, 5],
  [9, 4, 0, 0, 0, 6, 8, 0, 0],
  [8, 6, 0, 0, 2, 9, 3, 5, 0],
  [7, 0, 0, 0, 6, 5, 4, 8, 0],
  [0, 0, 0, 0, 0, 4, 2, 0, 0],
]

problem5 = [
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
]

solver = NumberPlaceSolver.new(problem2)
solver.print_board
if solver.solve
  puts "解けました！"
  solver.print_board
else
  puts "解けません"
end
