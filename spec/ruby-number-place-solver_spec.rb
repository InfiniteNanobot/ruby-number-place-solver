# number_place_solver_spec.rb

require 'rspec'
require_relative '../ruby-number-place-solver'

RSpec.describe NumberPlaceSolver do
  let(:problem4) do
    [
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
  end

  let(:solver) { NumberPlaceSolver.new(problem4) }

  describe '#solve' do
    it 'solves the number place puzzle' do
      expect(solver.solve).to eq(true)
    end
  end

  describe '#print_board' do
    it 'prints the board' do
      expect { solver.print_board }.to output.to_stdout
    end
  end

  describe '#valid?' do
    it 'returns true for valid number placement' do
      expect(solver.send(:valid?, 0, 0, 1)).to eq(true)
    end

    it 'returns false for invalid number placement in row' do
      expect(solver.send(:valid?, 0, 2, 7)).to eq(false)
    end

    it 'returns false for invalid number placement in column' do
      expect(solver.send(:valid?, 5, 4, 3)).to eq(false)
    end

    it 'returns false for invalid number placement in 3x3 block' do
      expect(solver.send(:valid?, 1, 1, 6)).to eq(false)
    end
  end
end

