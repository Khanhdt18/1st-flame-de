class AddDeliveryTimeToReservation < ActiveRecord::Migration[7.0]
  def change
    add_column :reservations, :delivery_time, :string
  end
end
