class AddCountryCodeToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_column :experiences, :country_code, :string
  end
end
