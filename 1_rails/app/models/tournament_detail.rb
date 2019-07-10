# frozen_string_literal: true

class TournamentDetail < ApplicationRecord

  def start_time
    return nil if schedule_start_time.blank?
    schedule_start_time.strftime("%H:%M")
  end

  def end_time
    return nil if schedule_end_time.blank?
    schedule_end_time.strftime("%H:%M")
  end
end
