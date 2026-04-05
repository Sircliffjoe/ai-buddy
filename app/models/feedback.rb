class Feedback < ApplicationRecord
  belongs_to :research_session
  belongs_to :user
end
