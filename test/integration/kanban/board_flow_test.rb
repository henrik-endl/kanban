require "test_helper"

class Kanban::BoardFlowTest < ActionDispatch::IntegrationTest
  TURBO_STREAM = { "Accept" => "text/vnd.turbo-stream.html, text/html" }

  test "board, cards, moving and comments" do
    post kanban.boards_path, params: { board: { name: "Projekt" } }
    board = Kanban::Board.last
    assert_redirected_to kanban.board_path(board)
    follow_redirect!
    assert_select "h1", "Projekt"
    assert_select "section h2", 3

    todo, doing = board.columns.first(2)
    post kanban.column_cards_path(todo), params: { card: { title: "Aufgabe" } }, headers: TURBO_STREAM
    assert_response :success
    card = Kanban::Card.last
    assert_equal todo, card.column

    post kanban.column_cards_path(todo), params: { card: { title: "" } }, headers: TURBO_STREAM
    assert_response :unprocessable_content

    patch kanban.move_card_path(card), params: { column_id: doing.id, position: 1 }
    assert_response :no_content
    assert_equal doing, card.reload.column

    patch kanban.card_path(card), params: { card: { title: "Neu", description: "Details" } }, headers: TURBO_STREAM
    assert_response :success
    assert_equal "Neu", card.reload.title

    post kanban.card_comments_path(card), params: { comment: { body: "Sieht gut aus" } }, headers: TURBO_STREAM
    assert_response :success
    assert_equal 1, card.comments.count

    get kanban.card_path(card)
    assert_select "p", "Sieht gut aus"

    delete kanban.comment_path(card.comments.first), headers: TURBO_STREAM
    assert_response :success
    assert_equal 0, card.comments.count

    delete kanban.card_path(card)
    assert_redirected_to kanban.board_path(board)
    assert_not Kanban::Card.exists?(card.id)
  end

  test "card cannot be moved to a column of another board" do
    card = Kanban::Board.create!(name: "A").columns.first.cards.create!(title: "X")
    foreign_column = Kanban::Board.create!(name: "B").columns.first

    patch kanban.move_card_path(card), params: { column_id: foreign_column.id, position: 1 }
    assert_response :not_found
  end
end
