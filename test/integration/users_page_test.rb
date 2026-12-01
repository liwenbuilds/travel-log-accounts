require "test_helper"

class UsersPageTest < ActionDispatch::IntegrationTest
  test "The sign-up form has fields for first name, last name, email and password." do
    get("/users/new")

    assert_response(:success)
    assert_select("form[action='/users'][method='post']") do
      assert_select("input[name='first_name']")
      assert_select("input[name='last_name']")
      assert_select("input[name='email']")
      assert_select("input[type='password'][name='password']")
    end
  end

  test "Signing up creates the traveler, logs them in and lands on the places page with their name showing." do
    post("/users", :params => { "first_name" => "Ada", "last_name" => "Park", "email" => "ada@example.com", "password" => "lisbon-in-march" })

    assert_not_nil(User.find_by({ "email" => "ada@example.com" }))
    assert_redirected_to("/places")

    follow_redirect!

    assert_select("nav", /Ada/)
    assert_select("nav a[href='/logout']")
  end
end
