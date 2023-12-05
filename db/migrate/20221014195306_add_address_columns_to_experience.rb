class AddAddressColumnsToExperience < ActiveRecord::Migration[7.0]
  def change
    add_column :experiences, :address_1, :string
    add_column :experiences, :address_2, :string
  end
end
