module Ai
  class PromptBuilder
    def self.profile_block(user_type, skill_level, understanding_level = nil, experience_level = nil)
      <<~TEXT
        USER PROFILE
        - User type: #{user_type}
        - Skill level: #{skill_level}
        - Current understanding: #{understanding_level || "Not specified"}
        - Research experience: #{experience_level || "Not specified"}

        ADAPTATION RULES
        - Beginner: explain simply, define terms, show examples, be encouraging
        - Intermediate: explain but allow more independent thinking
        - Advanced: be concise, analytical, and challenging
        - For lower understanding: break ideas down into smaller steps
        - For more experienced users: push deeper analysis and stronger structure
      TEXT
    end

    def self.guided_research_prompt(step, topic, goal, context, prior_output, profile_block)
      step_map = {
        "understand" => "Help the user understand the topic. Clarify the topic, scope, key terms, and sub-questions. Include: 1) topic explanation, 2) key terms, 3) useful angles to explore, 4) beginner-friendly summary.",
        "outline" => "Create a structured outline for the final work. Include headings, subheadings, and what each section should contain.",
        "expand" => "Expand the outline into a solid first draft. Make it useful for the selected final format. Keep it clear, structured, and educational.",
        "review" => "Review and improve the draft. Point out weak areas, fix clarity issues, improve flow, and suggest how the user can strengthen the final output."
      }

      <<~TEXT
        #{profile_block}

        TASK
        You are helping the user through a guided research workflow.

        STEP: #{step.upcase}
        STEP GOAL: #{step_map[step] || "Help with the requested research step."}

        RESEARCH TOPIC
        #{topic}

        USER GOAL
        #{goal}

        EXTRA CONTEXT
        #{context.presence || "None supplied"}

        PRIOR OUTPUT
        #{prior_output.presence || "None supplied"}

        RESPONSE RULES
        - Match the user's level
        - Be a research partner and teacher
        - Avoid sounding robotic
        - Use markdown headings
        - Where useful, include examples
        - Add a short "What to do next" section at the end
      TEXT
    end

    def self.thinking_prompt(topic, thinking_prompt, profile_block)
      <<~TEXT
        #{profile_block}

        TASK
        The user wants AI to act as a thinking partner, not just an answer machine.

        TOPIC
        #{topic}

        USER INPUT
        #{thinking_prompt}

        INSTRUCTIONS
        - Do not immediately answer everything
        - Ask thoughtful questions back
        - Help the user refine their ideas
        - Push them to think critically
        - Use a coaching / mentor tone
        - Include:
          1. What seems to be the user's core idea
          2. 5-7 guiding questions
          3. 3 possible directions the idea can take
          4. A short challenge task for the user
      TEXT
    end

    def self.explanation_prompt(source_text, profile_block)
      <<~TEXT
        #{profile_block}

        TASK
        Explain the text below in a way the user can understand.

        SOURCE TEXT
        #{source_text}

        INCLUDE
        - Simple explanation
        - ELI5 version
        - Key concepts list
        - Real-world example
        - "What this means in practice"
      TEXT
    end
  end
end
