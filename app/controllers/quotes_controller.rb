class QuotesController < ApplicationController
  before_action :set_quote, only: %i[show edit update destroy]
  before_action :require_login, except: [:index, :show]

  # GET /quotes or /quotes.json
  def index
    if logged_in? && is_administrator?
      @quotes = Quote.all
    elsif logged_in?
      @quotes = current_user.quotes
    else
      @quotes = Quote.where(public: true)
    end
  end

  # GET /quotes/1 or /quotes/1.json
  def show
  end

  # GET /quotes/new
  def new
    @quote = Quote.new
    3.times { @quote.quote_categories.build } # Allow up to 3 category selections per quote
    @quote.build_philosopher unless @quote.philosopher
  end

  # GET /quotes/1/edit
  def edit
    @quote.build_philosopher unless @quote.philosopher
    (3 - @quote.quote_categories.size).times { @quote.quote_categories.build } if @quote.quote_categories.size < 3
  end

  # POST /quotes
  def create
    @quote = Quote.new(quote_params)
    @quote.user = current_user

    if @quote.save
      redirect_to quote_url(@quote), notice: "Quote was successfully created."
    else
      rebuild_nested_fields
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /quotes/1
  def update
    # If an existing philosopher is chosen, ignore nested attributes
    if quote_params[:philosopher_id].present?
      @quote.assign_attributes(quote_params.except(:philosopher_attributes))
    else
      @quote.assign_attributes(quote_params)
    end

    if @quote.save
      redirect_to quote_url(@quote), notice: "Quote was successfully updated."
    else
      rebuild_nested_fields
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /quotes/1 or /quotes/1.json
  def destroy
    @quote.destroy
    redirect_to quotes_url, notice: "Quote was successfully deleted."
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_quote
    @quote = Quote.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def quote_params
    params.require(:quote).permit(
      :text,
      :publication_year,
      :owner_comment,
      :public,
      :user_id,
      :philosopher_id,
      quote_categories_attributes: [:id, :category_id, :_destroy],
      philosopher_attributes: [:id, :first_name, :last_name, :birth_year, :death_year, :biography]
    )
  end

  # Rebuild nested forms if validation fails
  def rebuild_nested_fields
    (3 - @quote.quote_categories.size).times { @quote.quote_categories.build } if @quote.quote_categories.size < 3
    @quote.build_philosopher unless @quote.philosopher
  end
end
