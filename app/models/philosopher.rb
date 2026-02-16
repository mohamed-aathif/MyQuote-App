class Philosopher < ApplicationRecord
    has_many :quotes
  
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :birth_year, numericality: { only_integer: true }, allow_nil: true
  validates :death_year, numericality: { only_integer: true }, allow_nil: true
end
