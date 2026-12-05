module Kanban
  class CommentsController < ApplicationController
    def create
      @card = Card.find(params.expect(:card_id))
      @comment = @card.comments.build(comment_params)
      saved = @comment.save

      respond_to do |format|
        format.turbo_stream { render status: saved ? :ok : :unprocessable_content }
        format.html { redirect_to @card, alert: (@comment.errors.full_messages.to_sentence unless saved) }
      end
    end

    def destroy
      @comment = Comment.find(params.expect(:id))
      @card = @comment.card
      @comment.destroy

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @card, status: :see_other }
      end
    end

    private
      def comment_params
        params.expect(comment: [ :body ])
      end
  end
end
