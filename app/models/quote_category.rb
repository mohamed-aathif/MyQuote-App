class QuoteCategory < ApplicationRecord
  belongs_to :quote
  belongs_to :category

  # Ensure category is selected
  validates :category_id, presence: true


end

