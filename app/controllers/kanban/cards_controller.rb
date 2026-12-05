module Kanban
  class CardsController < ApplicationController
    before_action :set_column, only: %i[new create]
    before_action :set_card, only: %i[show edit update destroy move]

    def new
      @card = @column.cards.build
    end

    def create
      @card = @column.cards.build(card_params)
      saved = @card.save

      respond_to do |format|
        format.turbo_stream { render status: saved ? :ok : :unprocessable_content }
        format.html { redirect_to @column.board, alert: (@card.errors.full_messages.to_sentence unless saved) }
      end
    end

    def show
    end

    def edit
    end

    def update
      if @card.update(card_params)
        respond_to do |format|
          format.turbo_stream
          format.html { redirect_to @card }
        end
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @card.destroy
      redirect_to @card.board, status: :see_other
    end

    def move
      column = @card.board.columns.find(params.expect(:column_id))
      @card.update!(column: column, position: params.expect(:position).to_i)
      head :no_content
    end

    private
      def set_column
        @column = Column.find(params.expect(:column_id))
      end

      def set_card
        @card = Card.find(params.expect(:id))
      end

      def card_params
        params.expect(card: [ :title, :description ])
      end
  end
end
