class Category < ApplicationRecord
    has_many :quote_categories, dependent: :destroy 
    has_many :quote, through: :quote_categories
    validates :name, presence: true, uniqueness: true

end
