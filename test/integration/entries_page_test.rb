require "test_helper"

class EntriesPageTest < ActionDispatch::IntegrationTest
  test "The place's page has a link to a form for logging an entry at that place." do
    place = Place.create({ "name" => "Lisbon" })

    get("/places/#{place["id"]}")

    assert_select("a[href='/entries/new?place_id=#{place["id"]}']")
  end

  test "The form has fields for the title, the description and the day it happened, and the user never types the place's id." do
    place = Place.create({ "name" => "Lisbon" })

    get("/entries/new?place_id=#{place["id"]}")

    assert_response(:success)
    assert_select("form[action='/entries'][method='post']") do
      assert_select("input[name='title']")
      assert_select("textarea[name='description']")
      assert_select("input[name='occurred_on']")
      assert_select("input[type='hidden'][name='place_id'][value='#{place["id"]}']")
    end
  end

  test "Submitting the form creates an entry for that place with the title, description and date that were entered." do
    place = Place.create({ "name" => "Lisbon" })

    post("/entries", :params => { "place_id" => place["id"], "title" => "Tram 28", "description" => "Rode the yellow tram", "occurred_on" => "2025-05-01" })

    entry = Entry.find_by({ "place_id" => place["id"] })
    assert_equal("Tram 28", entry["title"])
    assert_equal("Rode the yellow tram", entry["description"])
    assert_equal("2025-05-01", entry["occurred_on"].to_s)
  end

  test "After submitting, the user lands on the place's page and sees the new entry there." do
    place = Place.create({ "name" => "Lisbon" })

    post("/entries", :params => { "place_id" => place["id"], "title" => "Tram 28", "description" => "Rode the yellow tram", "occurred_on" => "2025-05-01" })
    assert_redirected_to("/places/#{place["id"]}")

    follow_redirect!

    assert_response(:success)
    assert_includes(response.body, "Tram 28")
    assert_includes(response.body, "Rode the yellow tram")
    assert_includes(response.body, "2025-05-01")
  end
end
