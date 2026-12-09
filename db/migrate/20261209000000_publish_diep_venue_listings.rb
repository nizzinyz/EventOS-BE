class PublishDiepVenueListings < ActiveRecord::Migration[8.1]
  def up
    add_column :venues, :public_listing, :boolean, default: false, null: false

    # These are curated listings, not an assertion of venue-owner verification.
    execute <<~SQL
      UPDATE venues SET public_listing = TRUE, updated_at = CURRENT_TIMESTAMP
      WHERE verification_status = 'draft'
        AND owner_id IN (SELECT id FROM users WHERE email = 'demo.venue@roam.local')
        AND name IN (
          'Diep in die Berg - Boardroom', 'Diep in die Berg - VIP Hall',
          'Diep in die Berg - Banquet Hall', 'Diep in die Berg - Conference 1',
          'Diep in die Berg - Conference 2', 'Diep in die Berg - Conference 4'
        )
    SQL
  end

  def down
    remove_column :venues, :public_listing
  end
end
