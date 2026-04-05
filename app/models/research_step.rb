class ResearchStep < ApplicationRecord
  belongs_to :research_session
  validates :step_name, presence: true
end
