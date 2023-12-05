# frozen_string_literal: true

module Categorize
  class FoodController < ApplicationController
    def index
      categories = Category.where(category_1: "Food").or(Category.where(category_2: "Food")).or(Category.where(category_3: "Food")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end