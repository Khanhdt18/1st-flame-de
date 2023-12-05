# frozen_string_literal: true

module Categorize
  class DrinksController < ApplicationController
    def index
      categories = Category.where(category_1: "Drinks").or(Category.where(category_2: "Drinks")).or(Category.where(category_3: "Drinks")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end