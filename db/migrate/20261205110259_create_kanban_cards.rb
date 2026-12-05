class CreateKanbanCards < ActiveRecord::Migration[8.0]
  def change
    create_table :kanban_cards do |t|
      t.references :column, null: false, foreign_key: { to_table: :kanban_columns }
      t.string :title, null: false
      t.text :description
      t.integer :position, null: false

      t.timestamps
    end
    add_index :kanban_cards, [ :column_id, :position ], unique: true
  end
end
