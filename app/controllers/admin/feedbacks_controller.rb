module Admin
  class FeedbacksController < Admin::BaseController
    def create
      @session = ResearchSession.find(params[:session_id])
      @feedback = @session.feedbacks.new(feedback_params)
      @feedback.user = current_user # The teacher/admin giving feedback

      if @feedback.save
        redirect_to admin_session_path(@session), notice: "Feedback sent to student!"
      else
        redirect_to admin_session_path(@session), alert: "Failed to send feedback."
      end
    end

    private

    def feedback_params
      params.require(:feedback).permit(:content)
    end
  end
end
