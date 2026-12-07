namespace :demo do
  desc "Fill missing public viewing contacts on the seeded demo owner's venues"
  task viewing_contacts: :environment do
    owner = User.find_by(email: "demo.venue@roam.local")
    abort "Demo venue owner not found; no records changed." unless owner

    # Sources checked 2026-12-07: venue websites and the City of Tshwane.
    contacts = {
      "Zwartkop Lapa Resort" => { viewing_phone: "012 666 7130", viewing_email: "zwartkoplapa@tshwane.gov.za" }, # https://www.tshwane.gov.za/?page_id=5021
      "The Glass Venue" => { viewing_email: "theglassvenue11@gmail.com" }, # https://theglassvenue.co.za/
      "At The River" => { viewing_phone: "082 970 0311" }, # https://at-theriver.co.za/
      "Tayfin Royale" => { viewing_email: "reception@tayfinroyale.co.za" }, # https://tayfinroyale.co.za/contact/
      "Velmoré Hotel & Spa" => { viewing_phone: "078 666 6000", viewing_email: "info@velmorehotel.co.za" } # https://www.velmorehotel.co.za/
    }
    contacts.each do |name, values|
      venue = Venue.find_by(owner: owner, name: name) || Venue.find_by(owner: owner, name: "Mock: #{name}")
      unless venue
        puts "Not found: #{name}"
        next
      end
      venue.with_lock do
        updates = values.select { |field, _| venue.public_send(field).blank? }
        if updates.any?
          updates[:viewing_note] = "Demo listing. Contact details are public; confirm viewing arrangements directly with the venue." if venue.viewing_note.blank?
          venue.update!(updates)
          puts "Updated: #{name}"
        else
          puts "Already has contact details: #{name}"
        end
      end
    end
    puts "Whispering Tree Tops omitted: published contact numbers conflict and need confirmation."
  end
end
