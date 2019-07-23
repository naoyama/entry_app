
class Admin::TournamentsController < ApplicationController
  def index
    @tournaments = Tournament.all
    render layout: "admin"
  end
  def new
    @tournament = Tournament.new
  end
  def edit
    @tournament = Tournament.find(params[:id])
  end
  def show
    @tournament = Tournament.find(params[:id])
    @tournament_details = TournamentDetail.where(tournament_id: 1)
  end
end