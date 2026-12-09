class PublishDiepRoomsById < ActiveRecord::Migration[8.1]
  def up
    # Emails are encrypted, so the original migration's plain SQL email
    # comparison cannot identify the demo owner. Match only the six known
    # hosted records by both ID and name instead.
    execute <<~SQL
      UPDATE venues AS venue
      SET public_listing = TRUE, updated_at = CURRENT_TIMESTAMP
      FROM (VALUES
        (20, 'Diep in die Berg - Boardroom'),
        (21, 'Diep in die Berg - VIP Hall'),
        (22, 'Diep in die Berg - Banquet Hall'),
        (23, 'Diep in die Berg - Conference 1'),
        (24, 'Diep in die Berg - Conference 2'),
        (25, 'Diep in die Berg - Conference 4')
      ) AS listing(id, name)
      WHERE venue.id = listing.id AND venue.name = listing.name
        AND venue.verification_status = 'draft'
    SQL
  end

  def down
    # A rollback must not unpublish a listing that was subsequently updated.
  end
end
