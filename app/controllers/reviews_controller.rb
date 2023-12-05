# frozen_string_literal: true

class ReviewsController < ApplicationController
  before_action :authenticate_user!

  def index
    @reviews = current_user.reviews.includes(reservation: :experience)
  end

  def new
    @experience = Experience.find(params[:format])
    @review = Review.new(user: current_user)
  end

  def create
    @experience = Experience.find(params[:format])
    @reviewable = @experience
    @user = current_user
    @review = @reviewable.reviews.create(
      user: current_user,
      rating: review_params[:rating],
      title: review_params[:title],
      body: review_params[:body]
    )

    if @review.save
      redirect_to review_path(@experience, @review) 
    else
      render :new
    end
  end

  def show
    @experience = Experience.find(params[:id])
    @review = Review.find(params[:format])
  end

  private

  def review_params 
    params.require(:review).permit(
      :rating, :title, :body
    )
  end
end