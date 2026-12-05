module Kanban
  class Board < ApplicationRecord
    DEFAULT_COLUMNS = [ "Offen", "In Arbeit", "Erledigt" ].freeze

    has_many :columns, -> { order(:position) }, dependent: :destroy
    has_many :cards, through: :columns

    validates :name, presence: true

    after_create :create_default_columns

    private
      def create_default_columns
        DEFAULT_COLUMNS.each { |name| columns.create!(name: name) }
      end
  end
end
