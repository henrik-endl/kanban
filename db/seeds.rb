board = Kanban::Board.find_or_create_by!(name: "Mein erstes Board")

if board.cards.none?
  todo, doing, done = board.columns.to_a

  todo.cards.create!(title: "Anforderungen sammeln", description: "Welche Funktionen braucht das Board?")
  todo.cards.create!(title: "Design-Entwurf erstellen")
  card = doing.cards.create!(title: "Datenmodell umsetzen", description: "Board, Column, Card und Comment.")
  card.comments.create!(body: "Positionen werden mit dem positioning-Gem verwaltet.")
  done.cards.create!(title: "Rails-App anlegen")
end
