class AddReviewsCountToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_column :experiences, :reviews_count, :integer
  end
end
