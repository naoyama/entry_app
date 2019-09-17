# frozen_string_literal: true

# トーナメント画面のコントローラー
class TournamentController < ApplicationController
  # -----------------------------------------
  # トーナメント一覧画面
  def index
    @tournament = Tournament.all
    @tournament_details = TournamentDetail.where(tournament_id: 1)
  end

  def show
    @tournament = Tournament.find(params[:id])
    @tournament_details = TournamentDetail.where(tournament_id: 1)
  end

  def entry
    @mode = params[:mode]
    @tournament = Tournament.find(params[:id])
    @user = User.find(1)
    user1 = { "name": @user.name, "check1": false, "check2": false, "check3": false }
    @entry_list = [user1]
    @tournament_details = TournamentDetail.where(tournament_id: 1)
  end
end
