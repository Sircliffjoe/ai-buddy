class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @recent_sessions = current_user.research_sessions.order(updated_at: :desc).limit(5)
    @recent_thinking = current_user.thinking_sessions.order(created_at: :desc).limit(3)
    @recent_explanations = current_user.explanation_requests.order(created_at: :desc).limit(3)
    
    @stats = {
      sessions_count: current_user.research_sessions.count,
      steps_completed: current_user.research_sessions.joins(:research_steps).count,
      reports_built: current_user.research_sessions.joins(:generated_report).count
    }
  end
end
