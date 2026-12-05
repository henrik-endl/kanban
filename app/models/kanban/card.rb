module Kanban
  class Card < ApplicationRecord
    belongs_to :column
    has_many :comments, -> { order(:created_at) }, dependent: :destroy

    positioned on: :column

    delegate :board, to: :column

    validates :title, presence: true
  end
end
