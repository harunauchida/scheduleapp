class Schedule < ApplicationRecord
    validates :title, presence: true, length: { maximum: 20 }
    validates :start_date, presence: true
    validates :end_date, presence: true
    validate :end_date_after_start_date
    validates :memo, length: { maximum: 500 }

    def end_date_after_start_date
    return if start_date.blank? || end_date.blank?
    errors.add(:end_date, "は開始日以降の日付にしてください") if end_date < start_date
    end
end

