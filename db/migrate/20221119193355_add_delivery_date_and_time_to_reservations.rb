class AddDeliveryDateAndTimeToReservations < ActiveRecord::Migration[7.0]
  def change
    add_column :reservations, :delivery_date, :date
    add_column :reservations, :delivery_time, :time
  end
end
