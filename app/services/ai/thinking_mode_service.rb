module Ai
  class ThinkingModeService
    def initialize(user)
      @user = user
      @client = Ai::Client.new
    end

    def call(topic, thinking_prompt, profile_data = {})
      profile = Ai::PromptBuilder.profile_block(
        profile_data[:user_type] || "General Learner",
        profile_data[:skill_level] || "Beginner",
        profile_data[:understanding_level],
        profile_data[:experience_level]
      )
      prompt = Ai::PromptBuilder.thinking_prompt(topic, thinking_prompt, profile)

      result = @client.chat(prompt)

      @user.thinking_sessions.create!(
        topic: topic,
        thinking_prompt: thinking_prompt,
        ai_response: result
      )

      log_usage("thinking_mode")
      result
    end

    private

    def log_usage(action)
      @user.usage_logs.create!(action: action)
    end
  end
end
