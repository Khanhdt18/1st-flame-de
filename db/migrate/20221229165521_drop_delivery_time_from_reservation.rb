class DropDeliveryTimeFromReservation < ActiveRecord::Migration[7.0]
  def change
    remove_column :reservations, :delivery_time
  end
end
