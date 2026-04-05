module Ai
  class GuidedResearchService
    def initialize(research_session)
      @session = research_session
      @user = research_session.user
      @client = Ai::Client.new
    end

    def call(step_name)
      prior_step = @session.research_steps.find_by(step_name: previous_step(step_name))
      prior_output = prior_step&.content

      profile = Ai::PromptBuilder.profile_block(
        @session.user_type, @session.skill_level, @session.understanding_level, @session.experience_level
      )
      prompt = Ai::PromptBuilder.guided_research_prompt(
        step_name, @session.topic, @session.user_goal, @session.context, prior_output, profile
      )

      result = @client.chat(prompt)

      step = @session.research_steps.find_or_initialize_by(step_name: step_name)
      step.update!(content: result)

      log_usage("guided_research_#{step_name}")
      result
    end

    private

    def previous_step(step)
      steps = [ "understand", "outline", "expand", "review" ]
      idx = steps.index(step)
      idx.positive? ? steps[idx - 1] : nil
    end

    def log_usage(action)
      @user.usage_logs.create!(action: action, metadata: { session_id: @session.id })
    end
  end
end
