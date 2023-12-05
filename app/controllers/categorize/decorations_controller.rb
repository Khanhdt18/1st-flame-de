# frozen_string_literal: true

module Categorize
  class DecorationsController < ApplicationController
    def index
      categories = Category.where(category_1: "Decorations").or(Category.where(category_2: "Decorations")).or(Category.where(category_3: "Decorations")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end