require "test_helper"

class PlacesPageTest < ActionDispatch::IntegrationTest
  test "The places page lists the name of every place." do
    Place.create({ "name" => "Lisbon" })
    Place.create({ "name" => "Kyoto" })

    get("/places")

    assert_response(:success)
    assert_includes(response.body, "Lisbon")
    assert_includes(response.body, "Kyoto")
  end

  test "When there are no places yet, the page says so instead of showing an empty list." do
    get("/places")

    assert_response(:success)
    assert_includes(response.body, "No places yet.")
    assert_not_includes(response.body, "<ul>")
  end

  test "The places page has a link to a form for adding a place." do
    get("/places")

    assert_select("a[href='/places/new']")
  end

  test "The form has a field for the place's name." do
    get("/places/new")

    assert_response(:success)
    assert_select("form[action='/places'][method='post'] input[name='name']")
  end

  test "Submitting the form creates a place with the name that was entered." do
    post("/places", :params => { "name" => "Lisbon" })

    assert_equal(1, Place.where({ "name" => "Lisbon" }).count)
  end

  test "After submitting, the user lands on the places page and sees the new place in the list." do
    post("/places", :params => { "name" => "Lisbon" })
    assert_redirected_to("/places")

    follow_redirect!

    assert_response(:success)
    assert_includes(response.body, "Lisbon")
  end

  test "Each place's name on the places page is a link to that place's page." do
    place = Place.create({ "name" => "Lisbon" })

    get("/places")

    assert_select("a[href='/places/#{place["id"]}']", { :text => "Lisbon" })
  end

  test "The place's page shows the place's name." do
    place = Place.create({ "name" => "Lisbon" })

    get("/places/#{place["id"]}")

    assert_response(:success)
    assert_select("h1", { :text => "Lisbon" })
  end

  test "The place's page lists each of its entries with its title, its description and the day it happened, and no entries from other places." do
    lisbon = Place.create({ "name" => "Lisbon" })
    kyoto = Place.create({ "name" => "Kyoto" })
    Entry.create({ "place_id" => lisbon["id"], "title" => "Tram 28", "description" => "Rode the yellow tram", "occurred_on" => "2025-05-01" })
    Entry.create({ "place_id" => lisbon["id"], "title" => "Pastel de nata", "description" => "Ate far too many", "occurred_on" => "2025-05-02" })
    Entry.create({ "place_id" => kyoto["id"], "title" => "Fushimi Inari", "description" => "Hiked the gates", "occurred_on" => "2025-06-10" })

    get("/places/#{lisbon["id"]}")

    assert_includes(response.body, "Tram 28")
    assert_includes(response.body, "Rode the yellow tram")
    assert_includes(response.body, "2025-05-01")
    assert_includes(response.body, "Pastel de nata")
    assert_includes(response.body, "Ate far too many")
    assert_includes(response.body, "2025-05-02")
    assert_not_includes(response.body, "Fushimi Inari")
    assert_not_includes(response.body, "Hiked the gates")
    assert_not_includes(response.body, "2025-06-10")
  end

  test "The place's page has a link back to the places page." do
    place = Place.create({ "name" => "Lisbon" })

    get("/places/#{place["id"]}")

    assert_select("a[href='/places']")
  end
end
