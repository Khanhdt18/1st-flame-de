class ChangeExperiencesReviewsCountAverageRatingColumns < ActiveRecord::Migration[7.0]
  def change
    change_column :experiences, :reviews_count, :integer, default: 0, null: false
    change_column :experiences, :average_rating, :decimal, default: 0, null: false
  end
end
