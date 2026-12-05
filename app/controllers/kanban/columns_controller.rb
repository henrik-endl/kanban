module Kanban
  class ColumnsController < ApplicationController
    before_action :set_column, only: %i[edit update destroy]

    def create
      board = Board.find(params.expect(:board_id))
      column = board.columns.build(column_params)

      if column.save
        redirect_to board
      else
        redirect_to board, alert: column.errors.full_messages.to_sentence
      end
    end

    def edit
    end

    def update
      if @column.update(column_params)
        redirect_to @column.board
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @column.destroy
      redirect_to @column.board, status: :see_other
    end

    private
      def set_column
        @column = Column.find(params.expect(:id))
      end

      def column_params
        params.expect(column: [ :name ])
      end
  end
end
