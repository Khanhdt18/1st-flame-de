# frozen_string_literal: true

module Categorize
  class VenuesController < ApplicationController
    def index
      categories = Category.where(category_1: "Venues").or(Category.where(category_2: "Venues")).or(Category.where(category_3: "Venues")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end