def solve_number_place(target)
  # 空いているマスを探す
  row, col = find_empty_cell(target)
  # 全てのマスが埋まっていた場合、解決済み
  return true if row.nil?

  # 1から9までの数字を試す
  (1..9).each do |num|
    if valid?(target, row, col, num)
      # 有効な数字をマスに仮配置
      target[row][col] = num
      # 次のマスを解く
      return true if solve_number_place(target)
      # 解けなければリセット（バックトラック）
      target[row][col] = 0
    end
  end
  # どの数字も使えない場合はfalse
  false
end

def find_empty_cell(sudoku)
  sudoku.each_with_index do |row, i|
    row.each_with_index do |num, j|
      # 空いているマス（値が0のマス）を返す
      return [i, j] if num.zero?
    end
  end
  # 空いているマスがない場合はnilを返す
  nil
end

def valid?(sudoku, row, col, num)
  # 行および列に既に同じ数字がないかチェック
  9.times do |i|
    return false if sudoku[row][i] == num || sudoku[i][col] == num
  end

  # 3x3のブロック内に同じ数字がないかチェック
  box_row, box_col = row / 3 * 3, col / 3 * 3
  box_row.upto(box_row + 2) do |i|
    box_col.upto(box_col + 2) { |j| return false if sudoku[i][j] == num }
  end
  # 全ての条件を満たす場合はtrueを返す
  true
end

def print_number_place(board)
  puts "-------------------------"
  # 見やすく表示
  board.each_with_index do |row, idx|
    row.each_with_index do |n, i|
      print "| " if i % 3 == 0 # 3マスごとに区切り
      print n.zero? ? '_ ' : "#{n} "
      print "|" if i == 8 # 行の終わり
    end
    puts ""
    puts "-------------------------" if idx % 3 == 2 # 3行ごとに区切り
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
  [0, 0, 0, 0, 0, 0, 0, 0, 0],
  [7, 0, 0, 4, 0, 0, 2, 0, 0],
  [8, 9, 0, 5, 6, 0, 3, 4, 0],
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
target = problem4
print_number_place(target)
if solve_number_place(target)
  puts "解けました！"
  print_number_place(target)
else
  puts "解けません"
end
