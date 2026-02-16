class RemoveQuoteCatIdFromQuoteCategories < ActiveRecord::Migration[8.0]
  def change
    remove_column :quote_categories, :quote_cat_id, :string
  end
end
