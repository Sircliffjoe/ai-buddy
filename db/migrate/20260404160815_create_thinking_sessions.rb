class CreateThinkingSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :thinking_sessions do |t|
      t.string :topic
      t.text :thinking_prompt
      t.text :ai_response
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
