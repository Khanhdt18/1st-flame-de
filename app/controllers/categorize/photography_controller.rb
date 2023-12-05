# frozen_string_literal: true

module Categorize
  class PhotographyController < ApplicationController
    def index
      categories = Category.where(category_1: "Photography").or(Category.where(category_2: "Photography")).or(Category.where(category_3: "Photography")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end