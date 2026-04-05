class ExplanationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @requests = current_user.explanation_requests.order(created_at: :desc)
    @new_request = current_user.explanation_requests.new
  end

  def create
    @request = current_user.explanation_requests.new(explanation_params)
    service = Ai::ExplanationService.new(current_user)

    begin
      @ai_explanation = service.call(@request.source_text, {
        user_type: "General Learner",
        skill_level: "Beginner"
      })

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to explanations_path, notice: "Explanation generated!" }
      end
    rescue => e
      flash[:alert] = "Explanation Error: #{e.message}"
      redirect_to explanations_path
    end
  end

  private

  def explanation_params
    params.require(:explanation_request).permit(:source_text)
  end
end
