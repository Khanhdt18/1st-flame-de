class RemoveExperienceCountryColumn < ActiveRecord::Migration[7.0]
  def change
    remove_column :experiences, :country
  end
end
