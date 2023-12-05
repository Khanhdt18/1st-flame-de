class CreateUnavailableDates < ActiveRecord::Migration[7.0]
  def change
    create_table :unavailable_dates do |t|
      t.date :unavailable_date
      t.references :user, null: false, foreign_key: true
    end
  end
end
