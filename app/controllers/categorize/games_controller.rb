# frozen_string_literal: true

module Categorize
  class GamesController < ApplicationController
    def index
      categories = Category.where(category_1: "Games").or(Category.where(category_2: "Games")).or(Category.where(category_3: "Games")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end