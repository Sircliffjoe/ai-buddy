class CreateExplanationRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :explanation_requests do |t|
      t.text :source_text
      t.text :ai_explanation
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
