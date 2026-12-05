class CreateKanbanColumns < ActiveRecord::Migration[8.0]
  def change
    create_table :kanban_columns do |t|
      t.references :board, null: false, foreign_key: { to_table: :kanban_boards }
      t.string :name, null: false
      t.integer :position, null: false

      t.timestamps
    end
    add_index :kanban_columns, [ :board_id, :position ], unique: true
  end
end
