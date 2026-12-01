class SessionsController < ApplicationController
  def new
    # render sessions/new view, the login form
    render({ :template => "sessions/new" })
  end

  def create
    # find the User whose email was typed in the form
    user = User.find_by({ "email" => params["email"] })
    # check the password
    if user && user["password"] == params["password"]
      # put the user's id in the session, then redirect
      session["user_id"] = user["id"]
      flash["notice"] = "Welcome back, #{user["first_name"]}."
      redirect_to("/places")
    else
      # otherwise redirect back to the login form
      flash["notice"] = "Nope."
      redirect_to("/login")
    end
  end

  def destroy
    # empty the session, then redirect
    session["user_id"] = nil
    flash["notice"] = "Goodbye."
    redirect_to("/places")
  end
end
