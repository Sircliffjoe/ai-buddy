class CreateResearchSteps < ActiveRecord::Migration[8.1]
  def change
    create_table :research_steps do |t|
      t.string :step_name
      t.text :content
      t.references :research_session, null: false, foreign_key: true

      t.timestamps
    end
  end
end
