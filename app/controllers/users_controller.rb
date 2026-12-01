class UsersController < ApplicationController
  def new
    # render users/new view, the sign-up form
    render({ :template => "users/new" })
  end

  def create
    # start with a new User
    user = User.new
    # assign the form's values to the User's columns
    user["first_name"] = params["first_name"]
    user["last_name"] = params["last_name"]
    user["email"] = params["email"]
    user["password"] = params["password"]
    # save the User row
    user.save
    # log the new user in, then redirect
    session["user_id"] = user["id"]
    flash["notice"] = "Welcome, #{user["first_name"]}."
    redirect_to("/places")
  end
end
