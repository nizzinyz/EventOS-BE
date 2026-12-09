class EnableDiepDemoEventTickets < ActiveRecord::Migration[8.1]
  def up
    execute <<~SQL
      UPDATE events AS event SET demo_checkout_enabled = TRUE
      FROM (VALUES
        (13, 'Demo: Pretoria Ideas Forum', 21),
        (14, 'Demo: Conference Showcase', 22)
      ) AS sample(id, title, venue_id)
      WHERE event.id = sample.id AND event.title = sample.title
        AND event.venue_id = sample.venue_id
    SQL
  end

  def down
    # Preserve any later changes to these sample events.
  end
end
