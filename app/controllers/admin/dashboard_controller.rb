module Admin
  class DashboardController < Admin::BaseController
    def index
      @total_users = User.count
      @total_sessions = ResearchSession.count
      @total_reports = GeneratedReport.count
      @recent_sessions = ResearchSession.order(created_at: :desc).limit(10)
      @top_topics = ResearchSession.group(:topic).order('count_all desc').limit(5).count
    end
  end
end
