class Category < ApplicationRecord
  validates :category_1, presence: true, inclusion: ["Photography", "Food", "Drinks", "Music", "Games", "Decorations", "MCs", "Make up", "Venues"]
  validates :category_2, inclusion: ["Please select", "Photography", "Food", "Drinks", "Music", "Games", "Decorations", "MCs", "Make up", "Venues"] 
  validates :category_3, inclusion: ["Please select", "Photography", "Food", "Drinks", "Music", "Games", "Decorations", "MCs", "Make up", "Venues"]
  belongs_to :experience
end

