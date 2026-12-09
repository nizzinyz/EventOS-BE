class EnableSampleEventDemoTickets < ActiveRecord::Migration[8.1]
  def up
    add_column :events, :demo_checkout_enabled, :boolean, default: false, null: false
    execute <<~SQL
      UPDATE events AS event SET demo_checkout_enabled = TRUE
      FROM (VALUES
        (1, 'Demo: Summer Rooftop Sessions'),
        (4, 'Demo: Zwartkop Riverside Market'),
        (5, 'Demo: Lapa Open-Air Cinema'),
        (6, 'Demo: Glass Venue Wedding Showcase'),
        (7, 'Demo: At The River Summer Festival'),
        (8, 'Demo: Tayfin Business Summit'),
        (9, 'Demo: Whispering Tree Tops Wedding Fair'),
        (10, 'Demo: Velmoré Leadership Summit'),
        (11, 'Demo: Photo Poster Rooftop Nights'),
        (12, 'Demo: Photo Poster Garden Gathering')
      ) AS sample(id, title)
      WHERE event.id = sample.id AND event.title = sample.title
    SQL
  end

  def down
    remove_column :events, :demo_checkout_enabled
  end
end
