class CreateDeliveryDetails < ActiveRecord::Migration[7.0]
  def change
    create_table :delivery_details do |t|
      t.references :user, null: false, foreign_key: true
      t.string :delivery_first_name
      t.string :delivery_last_name
      t.string :delivery_address_1
      t.string :delivery_address_2
      t.string :delivery_city
      t.string :delivery_zip_code
      t.string :delivery_phone_number
      t.string :delivery_country_code
    end
  end
end
