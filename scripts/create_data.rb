# The database as it stood the day you took the app over: four travelers who signed up while
# passwords were kept as typed, three places, and five entries written before entries had
# owners. Running this file puts the database back in exactly that state.
#
# Leave this file as it is. What happens to these rows next is your work, and it lives
# somewhere else.

User.destroy_all
Place.destroy_all
Entry.destroy_all

# The travelers. Their passwords are stored exactly as they typed them. The User model may
# check rows on the way in one day; these rows predate that, so they are saved without checks.

ben = User.new
ben["first_name"] = "Ben"
ben["last_name"] = "Block"
ben["email"] = "ben@example.com"
ben["password"] = "tacos123"
ben.save(:validate => false)

maya = User.new
maya["first_name"] = "Maya"
maya["last_name"] = "Okafor"
maya["email"] = "maya@example.com"
maya["password"] = "password123"
maya.save(:validate => false)

luis = User.new
luis["first_name"] = "Luis"
luis["last_name"] = "Ortega"
luis["email"] = "luis@example.com"
luis["password"] = "password123"
luis.save(:validate => false)

priya = User.new
priya["first_name"] = "Priya"
priya["last_name"] = "Raman"
priya["email"] = "priya@example.com"
priya["password"] = "kyoto-in-november"
priya.save(:validate => false)

# The places. Every traveler sees the same list.

lisbon = Place.new
lisbon["name"] = "Lisbon"
lisbon.save

kyoto = Place.new
kyoto["name"] = "Kyoto"
kyoto.save

door_county = Place.new
door_county["name"] = "Door County"
door_county.save

# The entries. Each one is something that happened, on the day it happened. None of them
# says who wrote it: user_id is empty in every row.

entry = Entry.new
entry["title"] = "Tram 28 at sunrise"
entry["description"] = "Rode the yellow tram from end to end before the crowds. Got off at Graca for coffee and a view of the river."
entry["occurred_on"] = "2026-03-14"
entry["place_id"] = lisbon.id
entry.save

entry = Entry.new
entry["title"] = "Grilled sardines in Alfama"
entry["description"] = "Dinner on a staircase, six sardines, a plate of bread and a lot of lemon. The restaurant had four tables."
entry["occurred_on"] = "2026-03-15"
entry["place_id"] = lisbon.id
entry.save

entry = Entry.new
entry["title"] = "Fushimi Inari before breakfast"
entry["description"] = "Walked the torii gates up the mountain at 6 am. Nearly nobody else, and the light came through orange."
entry["occurred_on"] = "2025-11-02"
entry["place_id"] = kyoto.id
entry.save

entry = Entry.new
entry["title"] = "Nishiki Market lunch"
entry["description"] = "Ate my way down the market: tamagoyaki on a stick, pickles, a matcha soft serve. Bought a knife I did not need."
entry["occurred_on"] = "2025-11-03"
entry["place_id"] = kyoto.id
entry.save

entry = Entry.new
entry["title"] = "Fish boil at the harbor"
entry["description"] = "Watched them throw kerosene on the fire to boil it over. Whitefish, potatoes, onions, cherry pie after."
entry["occurred_on"] = "2026-07-18"
entry["place_id"] = door_county.id
entry.save

puts "There are now #{User.all.count} travelers, #{Place.all.count} places and #{Entry.all.count} entries."
