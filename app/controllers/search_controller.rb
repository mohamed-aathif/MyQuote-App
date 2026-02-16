class SearchController < ApplicationController
  def index
    category_query = params[:category_query]

    if category_query.present?
      @quotematch = Quote.joins(quote_categories: :category)
                         .where("categories.name LIKE ?", "%#{category_query}%")
                         .distinct
    else
      @quotematch = []
    end
  end
end
