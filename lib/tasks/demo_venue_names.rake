namespace :demo do
  desc "Remove the Mock prefix from the demo owner's venue names"
  task venue_names: :environment do
    owner = User.find_by(email: "demo.venue@roam.local")
    abort "Demo venue owner not found; no records changed." unless owner
    names = [ "The Glass Venue", "At The River", "Tayfin Royale", "Whispering Tree Tops", "Velmoré Hotel & Spa" ]
    names.each do |name|
      venue = Venue.find_by(owner: owner, name: "Mock: #{name}")
      next unless venue
      if Venue.where(name: name, city: venue.city).where.not(id: venue.id).exists?
        puts "Skipped #{name}: a matching venue already exists."
        next
      end
      venue.update!(name: name, description: venue.description.to_s.sub(/\AMock owner-onboarding listing/, "Sample listing"))
      puts "Updated: #{name}"
    end
  end
end
