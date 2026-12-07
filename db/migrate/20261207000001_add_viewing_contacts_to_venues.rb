class AddViewingContactsToVenues < ActiveRecord::Migration[8.1]
  def change
    add_column :venues, :viewing_phone, :string
    add_column :venues, :viewing_whatsapp, :string
    add_column :venues, :viewing_email, :string
    add_column :venues, :viewing_note, :string
  end
end
