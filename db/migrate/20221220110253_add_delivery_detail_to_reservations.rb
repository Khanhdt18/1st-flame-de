class AddDeliveryDetailToReservations < ActiveRecord::Migration[7.0]
  def change
    add_column :reservations, :delivery_first_name, :string
    add_column :reservations, :delivery_last_name, :string
    add_column :reservations, :delivery_address_1, :string
    add_column :reservations, :delivery_address_2, :string
    add_column :reservations, :delivery_city, :string
    add_column :reservations, :delivery_zip_code, :string
    add_column :reservations, :delivery_phone_number, :string
    add_column :reservations, :delivery_country_code, :string   
  end
end
