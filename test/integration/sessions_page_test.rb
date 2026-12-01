require "test_helper"

class SessionsPageTest < ActionDispatch::IntegrationTest
  test "Logging in with the right email and password lands on the places page with the traveler's name showing." do
    post("/users", :params => { "first_name" => "Ada", "last_name" => "Park", "email" => "ada@example.com", "password" => "lisbon-in-march" })
    get("/logout")

    post("/login", :params => { "email" => "ada@example.com", "password" => "lisbon-in-march" })
    assert_redirected_to("/places")

    follow_redirect!

    assert_select("nav", /Ada/)
  end

  test "Logging in with the wrong password goes back to the login form and nobody is logged in." do
    post("/users", :params => { "first_name" => "Ada", "last_name" => "Park", "email" => "ada@example.com", "password" => "lisbon-in-march" })
    get("/logout")

    post("/login", :params => { "email" => "ada@example.com", "password" => "kyoto" })
    assert_redirected_to("/login")

    follow_redirect!

    assert_select("nav a[href='/login']")
    assert_select("nav a[href='/logout']", 0)
  end

  test "Logging out shows the sign-up and login links again." do
    post("/users", :params => { "first_name" => "Ada", "last_name" => "Park", "email" => "ada@example.com", "password" => "lisbon-in-march" })

    get("/logout")
    follow_redirect!

    assert_select("nav a[href='/users/new']")
    assert_select("nav a[href='/login']")
  end
end
