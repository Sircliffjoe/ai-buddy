# AI Research Buddy

A full Rails 8 SaaS application for AI-powered guided research and learning. Built as a replacement for the Streamlit MVP.

## Features

- **Guided Research Flow**: 4-step interactive process (Understand -> Outline -> Expand -> Review).
- **Thinking Partner Mode**: AI acts as a mentor, asking guiding questions.
- **Explanation Layer**: Simplifies complex text for students (ELI5, key concepts).
- **Report Builder**: Aggregates research into a final polished report.
- **Teacher Dashboard**: Admin area for reviewing student work and providing feedback.
- **Exports**: Download reports as PDF or DOCX.
- **SaaS Foundation**: User authentication, usage logging, and subscription structure.

## Tech Stack

- **Rails 8.1.3**
- **SaaS Core**: PostgreSQL, Devise
- **Hotwire**: Turbo, Stimulus for reactive UI
- **Styling**: Bootstrap 5 + Bootstrap Icons
- **AI Integration**: OpenRouter API via `openai` gem
- **Exports**: Prawn (PDF), Docx (Word)

## Setup Instructions

1. **Clone the repository**:
   ```bash
   # Already in /home/eventro/Project/ai_research_buddy
   ```

2. **Install dependencies**:
   ```bash
   bundle install
   ```

3. **Set up the database**:
   ```bash
   bin/rails db:prepare
   ```

4. **Environment Variables**:
   Create a `.env` file in the root directory:
   ```env
   OPENROUTER_API_KEY=your_key_here
   OPENROUTER_MODEL=openrouter/auto
   ```

5. **Start the server**:
   ```bash
   bin/dev
   ```

## Development

- **Controllers**: `app/controllers`
- **Models**: `app/models`
- **Services**: `app/services/ai` (Core AI logic)
- **Views**: `app/views` (Using Hotwire/Turbo)
- **Admin**: `app/controllers/admin` and `app/views/admin`
