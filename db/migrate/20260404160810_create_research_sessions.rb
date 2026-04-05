class CreateResearchSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :research_sessions do |t|
      t.string :topic
      t.text :user_goal
      t.text :context
      t.string :user_type
      t.string :skill_level
      t.string :understanding_level
      t.string :experience_level
      t.string :output_format
      t.string :tone
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
