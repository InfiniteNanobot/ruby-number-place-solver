def solve_sudoku(sudoku)
  # 空いているマスを探す
  row, col = find_empty_cell(sudoku)

  # 全てのマスが埋まっていれば解けた
  return true if row.nil?

  # 1から9までの数字を試す
  (1..9).each do |num|
    if valid?(sudoku, row, col, num)
      sudoku[row][col] = num

      # 次のマスへ
      if solve_sudoku(sudoku)
        return true
      end

      # バックトラック
      sudoku[row][col] = 0
    end
  end

  return false
end

# 空いているマスを探す関数
def find_empty_cell(sudoku)
  sudoku.each_with_index do |row, i|
    row.each_with_index do |num, j|
      return [i, j] if num == 0
    end
  end
  nil
end

# 数字が有効かチェックする関数
def valid?(sudoku, row, col, num)
  # 行と列をチェック
  (0..8).each do |i|
    return false if sudoku[row][i] == num || sudoku[i][col] == num
  end

  # 3x3のブロックをチェック
  box_row = row / 3
  box_col = col / 3
  (box_row * 3).upto(box_row * 3 + 2) do |i|
    (box_col * 3).upto(box_col * 3 + 2) do |j|
      return false if sudoku[i][j] == num
    end
  end
  true
end

def print_number_place(target)
  target.each { |row|
    row.each_with_index { |n, i|
      if n == 0
        n = "_"
      end
      if (i % 3) == 0
        print("|" + n.to_s + " ")
      end
      if (i % 3) == 1
        print(n.to_s + " ")
      end
      if (i % 3) == 2
        print(n.to_s + "")
        if i == 8
          print("|")
          puts ""
        end
      end
    }
  }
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
target = problem3
print_number_place(target)
if solve_sudoku(target)
  puts "解けました！"
  target.each { |row| p row }
else
  puts "解けません"
end
