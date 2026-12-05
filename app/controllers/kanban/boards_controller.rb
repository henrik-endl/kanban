module Kanban
  class BoardsController < ApplicationController
    before_action :set_board, only: %i[show edit update destroy]

    def index
      @boards = Board.order(:name)
      @board = Board.new
    end

    def show
      @columns = @board.columns.includes(cards: :comments)
    end

    def create
      @board = Board.new(board_params)

      if @board.save
        redirect_to @board
      else
        @boards = Board.order(:name)
        render :index, status: :unprocessable_content
      end
    end

    def edit
    end

    def update
      if @board.update(board_params)
        redirect_to @board
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @board.destroy
      redirect_to boards_path, status: :see_other
    end

    private
      def set_board
        @board = Board.find(params.expect(:id))
      end

      def board_params
        params.expect(board: [ :name ])
      end
  end
end
