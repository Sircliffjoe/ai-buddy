class ResearchSession < ApplicationRecord
  belongs_to :user
  has_many :research_steps, dependent: :destroy
  has_one :generated_report, dependent: :destroy
  has_many :feedbacks, dependent: :destroy
  has_one_attached :assignment_brief

  validates :topic, presence: true
end
