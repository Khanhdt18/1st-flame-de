# frozen_string_literal: true

module Categorize
  class McsController < ApplicationController
    def index
      categories = Category.where(category_1: "MCs").or(Category.where(category_2: "MCs")).or(Category.where(category_3: "MCs")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end