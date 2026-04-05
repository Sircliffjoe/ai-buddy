class ThinkingSessionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @sessions = current_user.thinking_sessions.order(created_at: :desc)
    @new_session = current_user.thinking_sessions.new
  end

  def create
    @session = current_user.thinking_sessions.new(thinking_params)
    service = Ai::ThinkingModeService.new(current_user)

    begin
      # We just need the response, the service saves the record
      @ai_response = service.call(@session.topic, @session.thinking_prompt, {
        user_type: "General Learner",
        skill_level: "Beginner"
      })

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to thinking_sessions_path, notice: "AI responded!" }
      end
    rescue => e
      flash[:alert] = "Thinking Error: #{e.message}"
      redirect_to thinking_sessions_path
    end
  end

  private

  def thinking_params
    params.require(:thinking_session).permit(:topic, :thinking_prompt)
  end
end
