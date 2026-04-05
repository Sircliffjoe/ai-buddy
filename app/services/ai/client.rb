module Ai
  class Client
    attr_reader :client, :model

    def initialize(api_key: nil, model: nil)
      @api_key = api_key || ENV.fetch("OPENROUTER_API_KEY")
      @model = model || ENV.fetch("OPENROUTER_MODEL", "openrouter/auto")

      @client = OpenAI::Client.new(
        api_key: @api_key,
        base_url: "https://openrouter.ai/api/v1",
        timeout: 60
      )
    end

    def chat(prompt, system_message: default_system_message, temperature: 0.7)
      response = client.chat.completions.create(
        model: model,
        messages: [
          { role: "system", content: system_message },
          { role: "user", content: prompt }
        ],
        temperature: temperature,
        request_options: {
          extra_headers: {
            "HTTP-Referer" => "http://localhost:3000",
            "X-Title" => "AI Research Buddy"
          }
        }
      )

      # In 0.57.0, the response is a ChatCompletion object.
      # We use method calls to access the content.
      content = response.choices.first.message.content

      content&.strip
    end

    private

    def default_system_message
      <<~TEXT
        You are an AI research companion, teacher, and thinking partner.
        Adapt to the user's skill level, understanding, and experience.
        Do not just dump answers; guide, explain, and structure the thinking process.
      TEXT
    end
  end
end
