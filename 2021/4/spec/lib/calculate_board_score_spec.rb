require 'spec_helper'

RSpec.describe CalculateBoardScore do
  subject { described_class.new(board, numbers).call }

  let(:board) do
    [
      [1,2,3],
      [4,5,6],
      [7,8,9],
    ]
  end

  context 'when a row completes a board' do
    let(:numbers) { [1, 2, 3, 4, 5, 6, 7, 8, 9] }

    it 'calculates when a board wins by column' do
      expect(subject.win_position).to eq 2
    end

    it 'calculates the correct score' do
      expect(subject.score).to eq 117
    end
  end

  context 'when a column completes a board' do
    let(:numbers) { [1, 2, 4, 6, 7, 8, 9, 3, 5] }

    it 'calculates when a board wins by column' do
      expect(subject.win_position).to eq 4
    end

    it 'calculates the correct score' do
      expect(subject.score).to eq 175
    end
  end
end