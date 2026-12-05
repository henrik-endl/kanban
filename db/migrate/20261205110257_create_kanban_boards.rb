class CreateKanbanBoards < ActiveRecord::Migration[8.0]
  def change
    create_table :kanban_boards do |t|
      t.string :name, null: false

      t.timestamps
    end
  end
end
