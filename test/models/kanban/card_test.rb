require "test_helper"

class CardTest < ActiveSupport::TestCase
  setup do
    @board = Kanban::Board.create!(name: "Test")
    @todo, @doing, @done = @board.columns.to_a
  end

  test "new board gets default columns" do
    assert_equal [ "Offen", "In Arbeit", "Erledigt" ], @board.columns.map(&:name)
  end

  test "cards are appended and can be moved between columns" do
    a = @todo.cards.create!(title: "A")
    b = @todo.cards.create!(title: "B")
    @doing.cards.create!(title: "C")
    assert_equal [ 1, 2 ], [ a.position, b.position ]

    b.update!(column: @doing, position: 1)

    assert_equal [ "A" ], @todo.cards.reload.map(&:title)
    assert_equal [ "B", "C" ], @doing.cards.reload.map(&:title)
  end

  test "cards can be reordered within a column" do
    a = @todo.cards.create!(title: "A")
    @todo.cards.create!(title: "B")
    @todo.cards.create!(title: "C")

    a.update!(position: 3)

    assert_equal [ "B", "C", "A" ], @todo.cards.reload.map(&:title)
  end

  test "title is required" do
    assert_not Kanban::Card.new(column: @todo).valid?
  end
end
