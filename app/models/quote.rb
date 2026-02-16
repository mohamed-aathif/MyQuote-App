class Quote < ApplicationRecord
  belongs_to :user
  belongs_to :philosopher, optional: true

  has_many :quote_categories, dependent: :destroy
  has_many :categories, through: :quote_categories

  accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true
  accepts_nested_attributes_for :philosopher,
  reject_if: proc { |attrs| attrs['first_name'].blank? && attrs['last_name'].blank? && attrs['birth_year'].blank? && attrs['death_year'].blank? && attrs['biography'].blank? }


  validates :text, presence: true, length: { minimum: 5, maximum: 1000 }
  validates :publication_year, numericality: { only_integer: true, greater_than_or_equal_to: 0, allow_nil: true }
  validates :owner_comment, length: { maximum: 250 }
  validates :quote_categories, length: { minimum: 1, message: "You must select at least one category" }
end
