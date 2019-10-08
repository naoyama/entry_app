# frozen_string_literal: true

class ItemMaster < ApplicationRecord
    has_many :tournament_detail, dependent: :destroy
end
