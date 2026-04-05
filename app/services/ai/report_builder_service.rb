module Ai
  class ReportBuilderService
    def initialize(research_session, report_notes = nil)
      @session = research_session
      @user = research_session.user
      @report_notes = report_notes
      @client = Ai::Client.new
    end

    def call
      source_bundle = @session.research_steps.order(:id).map do |step|
        "### #{step.step_name.titleize}\n#{step.content}"
      end.join("\n\n")

      profile = Ai::PromptBuilder.profile_block(
        @session.user_type, @session.skill_level
      )

      prompt = <<~TEXT
        #{profile}

        TASK
        Build a final #{@session.output_format.downcase} from the guided research material.

        TOPIC
        #{@session.topic}

        USER GOAL
        #{@session.user_goal}

        SOURCE MATERIAL
        #{source_bundle}

        EXTRA REPORT NOTES
        #{@report_notes.presence || "None"}

        TONE
        #{@session.tone}

        REQUIREMENTS
        - Produce a polished final draft
        - Include a strong introduction
        - Organize the body properly
        - End with a clear conclusion
        - Keep the writing aligned with the user's level
        - Add a short "Possible improvements" section at the end
      TEXT

      result = @client.chat(prompt)

      report = @session.generated_report || @session.build_generated_report(user: @user)
      report.update!(report_content: result)

      log_usage("report_builder")
      result
    end

    private

    def log_usage(action)
      @user.usage_logs.create!(action: action, metadata: { session_id: @session.id })
    end
  end
end
