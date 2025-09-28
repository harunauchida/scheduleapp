class User < ApplicationRecord
    validates :title, presence: true
    validates :start_date, presence: true
    validates :end_date, presence: true
    validates :title, length: { maximum:20 }
    validates :introduction, length: { maximum:500 }
    validate :end_date_after_start_date
end

private

  def end_date_after_start_date
    if start_date.present? && end_date.present?
      if end_date < start_date
        errors.add(:end_date, "は開始日以降の日付を入力してください")
      end
    end
  end
