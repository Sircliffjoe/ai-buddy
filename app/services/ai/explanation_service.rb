module Ai
  class ExplanationService
    def initialize(user)
      @user = user
      @client = Ai::Client.new
    end

    def call(source_text, profile_data = {})
      profile = Ai::PromptBuilder.profile_block(
        profile_data[:user_type] || "General Learner",
        profile_data[:skill_level] || "Beginner"
      )
      prompt = Ai::PromptBuilder.explanation_prompt(source_text, profile)

      result = @client.chat(prompt)

      @user.explanation_requests.create!(
        source_text: source_text,
        ai_explanation: result
      )

      log_usage("explanation_layer")
      result
    end

    private

    def log_usage(action)
      @user.usage_logs.create!(action: action)
    end
  end
end
