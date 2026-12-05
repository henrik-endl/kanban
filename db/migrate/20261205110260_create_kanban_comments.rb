class CreateKanbanComments < ActiveRecord::Migration[8.0]
  def change
    create_table :kanban_comments do |t|
      t.references :card, null: false, foreign_key: { to_table: :kanban_cards }
      t.text :body, null: false

      t.timestamps
    end
  end
end
