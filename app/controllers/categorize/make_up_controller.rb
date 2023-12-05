# frozen_string_literal: true

module Categorize
  class MakeUpController < ApplicationController
    def index
      categories = Category.where(category_1: "Make up").or(Category.where(category_2: "Make up")).or(Category.where(category_3: "Make up")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end