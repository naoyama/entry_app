# frozen_string_literal: true

class Tournament < ApplicationRecord
  has_one_attached :image
  belongs_to :tournament_master
  has_many :tournament_detail, dependent: :destroy
  WEEKS = ["月", "火", "水", "木", "金", "土", "日"]

  def schedule_date
    return nil if schedule.blank?
    index = Date.parse(schedule).strftime("%u").to_i
    Date.parse(schedule).strftime("%Y/%m/%d(#{Tournament::WEEKS[index - 1]})")
  end

  def start_date
    return nil if application_start_date.blank?
    index = application_start_date.strftime("%u").to_i
    application_start_date.strftime("%Y/%m/%d(#{Tournament::WEEKS[index - 1]}) %H:%M")
  end

  def end_date
    return nil if application_end_date.blank?
    index = application_end_date.strftime("%u").to_i
    application_end_date.strftime("%Y/%m/%d(#{Tournament::WEEKS[index - 1]}) %H:%M")
  end

  def rainy_flg
    return nil if rainy.blank?
    return "※雨天中止" if rainy == 0
    "※予備日あり"
  end

  def application_term
    # 申し込み期間中かどうか
    if application_start_date <= Time.zone.now && Time.zone.now <= application_end_date
      return 1
    elsif application_start_date > DateTime.now
      return 2
    elsif application_end_date < DateTime.now
      return 0
    end
  end
end
