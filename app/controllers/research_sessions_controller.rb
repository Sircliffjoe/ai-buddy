class ResearchSessionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_session, only: [ :show, :generate_step ]

  def index
    @sessions = current_user.research_sessions.order(updated_at: :desc)
  end

  def show
    @steps = @session.research_steps.index_by(&:step_name)
    @current_step = params[:step] || determine_next_step
  end

  def new
    @session = current_user.research_sessions.new
  end

  def create
    @session = current_user.research_sessions.new(session_params)
    if @session.save
      redirect_to research_session_path(@session, step: "understand"), notice: "Research session started!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def generate_step
    step_name = params[:step_name]
    service = Ai::GuidedResearchService.new(@session)

    begin
      @content = service.call(step_name)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to research_session_path(@session, step: step_name) }
      end
    rescue => e
      @error_message = e.message
      @error_backtrace = e.backtrace
      respond_to do |format|
        format.turbo_stream { render "generate_step_error" }
        format.html do
          flash[:alert] = "Error generating step: #{e.message}"
          redirect_to research_session_path(@session, step: step_name)
        end
      end
    end
  end

  private

  def set_session
    @session = current_user.research_sessions.find(params[:id] || params[:research_session_id])
  end

  def determine_next_step
    steps = [ "understand", "outline", "expand", "review" ]
    completed = @session.research_steps.pluck(:step_name)
    steps.find { |s| !completed.include?(s) } || "review"
  end

  def session_params
    params.require(:research_session).permit(
      :topic, :user_goal, :context, :user_type, :skill_level,
      :understanding_level, :experience_level, :output_format, :tone,
      :assignment_brief
    )
  end
end
