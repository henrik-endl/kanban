module Kanban
  class Column < ApplicationRecord
    belongs_to :board
    has_many :cards, -> { order(:position) }, dependent: :destroy

    positioned on: :board

    validates :name, presence: true
  end
end
