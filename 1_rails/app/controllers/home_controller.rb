# frozen_string_literal: true

# ホーム画面のコントローラー
class HomeController < ApplicationController
  # -----------------------------------------
  # ホーム画面
  def index
    @tournament = Tournament.all.order(schedule: :desc)
  end
end
