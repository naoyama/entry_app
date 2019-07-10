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
    user1 = { "name": "錦織圭", "check1": false, "check2": true, "check3": false }
    user2 = { "name": "西岡良仁", "check1": true, "check2": false, "check3": true }
    @entry_list = [user1, user2]
    @tournament_details = TournamentDetail.where(tournament_id: 1)
  end
end
