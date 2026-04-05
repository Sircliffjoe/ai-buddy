class CreateGeneratedReports < ActiveRecord::Migration[8.1]
  def change
    create_table :generated_reports do |t|
      t.text :report_content
      t.references :research_session, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
