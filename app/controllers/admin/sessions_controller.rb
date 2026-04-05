module Admin
  class SessionsController < Admin::BaseController
    def index
      @sessions = ResearchSession.all.order(created_at: :desc)
    end

    def show
      @session = ResearchSession.find(params[:id])
      @steps = @session.research_steps.index_by(&:step_name)
      @feedback = @session.feedbacks.new
    end
  end
end
