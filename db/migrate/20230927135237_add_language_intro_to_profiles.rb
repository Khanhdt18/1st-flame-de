class AddLanguageIntroToProfiles < ActiveRecord::Migration[7.0]
  def change
    add_column :profiles, :language_1, :string
    add_column :profiles, :language_2, :string
    add_column :profiles, :language_3, :string
    add_column :profiles, :intro, :text
  end
end
