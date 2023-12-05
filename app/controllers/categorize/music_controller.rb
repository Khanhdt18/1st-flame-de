# frozen_string_literal: true

module Categorize
  class MusicController < ApplicationController
    def index
      categories = Category.where(category_1: "Music").or(Category.where(category_2: "Music")).or(Category.where(category_3: "Music")) 
      @experiences = Experience.where(status: "approved").where(categories: categories)
    end
  end
end