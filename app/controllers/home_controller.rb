class HomeController < ApplicationController
  def index
    # Show the 10 most recent public quotes (newest first)
    @quotes = Quote.includes(:categories)
                   .where(public: true)
                   .order(publication_year: :desc)
                   .limit(10)
  end

  def uquotes
    # Show the logged-in user's quotes in descending order of publish_year
    @quotes = Quote.includes(:categories)
                   .where(user_id: session[:user_id])
                   .order(publication_year: :desc)
  end
end
