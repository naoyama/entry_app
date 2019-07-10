
class Admin::TournamentsController < ApplicationController
  def index
    @tournaments = Tournament.all
    render layout: "admin"
  end
end