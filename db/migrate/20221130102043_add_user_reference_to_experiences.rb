class AddUserReferenceToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_reference :experiences, :user, null: true, foreign_key: true
  end
end
