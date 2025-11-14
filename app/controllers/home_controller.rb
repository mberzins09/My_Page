class HomeController < ApplicationController
  def index
    # Initialize the game if not started
    session[:secret_number] ||= rand(1..100)
    session[:guess_count] ||= 0
    session[:message] ||= "Guess a number between 1 and 100!"
  end

  def about
    birthdate = DateTime.new(1989, 8, 9, 14, 0, 0)

    now = DateTime.now

    total_seconds = Time.now.to_i - birthdate.to_i
    total_seconds = 0 if total_seconds < 0

    # Years (approximate, assumes 365 days per year)
    years, rem = total_seconds.divmod(365 * 24 * 3600)

    # Days (0..364)
    days, rem = rem.divmod(24 * 3600)

    # Hours (0..23)
    hours, rem = rem.divmod(3600)

    # Minutes (0..59)
    minutes, seconds = rem.divmod(60)

    @age_years = years
    @age_days = days
    @age_hours = hours
    @age_minutes = minutes
    @age_seconds = seconds
  end

  def experience
  end

  def projects
  end

  def guess_number
    guessed = params[:guess].to_i
    secret = session[:secret_number]

    session[:guess_count] ||= 0
    session[:guess_count] += 1

    if guessed < secret
      session[:message] = "#{guessed} is too small! Guess higher."
    elsif guessed > secret
      session[:message] = "#{guessed} is too big! Guess lower."
    else
      session[:message] = "Correct! #{guessed} is the number! You won in #{session[:guess_count]} guesses."
    end

    redirect_to root_path
  end

  def reset_game
    session[:secret_number] = rand(1..100)
    session[:guess_count] = 0
    session[:message] = "New game started! Guess a number between 1 and 100!"
    redirect_to root_path
  end
end
