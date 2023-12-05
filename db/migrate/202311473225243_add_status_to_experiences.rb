class AddStatusToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_column :experiences, :status, :string
  end
end
