module ExportService
  class Pdf
    def self.call(report)
      Prawn::Document.new do |pdf|
        pdf.font_families.update("Helvetica" => {
          normal: "Helvetica",
          bold: "Helvetica-Bold"
        })
        pdf.font "Helvetica"
        
        pdf.text "Research Report: #{report.research_session.topic}", size: 24, style: :bold
        pdf.text "Generated for: #{report.user.name}", size: 12, color: "666666"
        pdf.move_down 20
        
        pdf.text "Goal: #{report.research_session.user_goal}", style: :italic
        pdf.move_down 10
        pdf.stroke_horizontal_rule
        pdf.move_down 20
        
        # We'd normally use a markdown parser to handle simple_format better in PDF
        # but for now we'll do basic line breakdown
        pdf.text report.report_content, inline_format: true
        
        pdf.page_count.times do |i|
          pdf.go_to_page(i + 1)
          pdf.text_box "Page #{i + 1} of #{pdf.page_count}", at: [pdf.bounds.right - 80, 0], size: 9
        end
      end.render
    end
  end

  class Docx
    def self.call(report)
      doc = Docx::Document.new
      doc.add_paragraph("Research Report: #{report.research_session.topic}", style: 'Heading 1')
      doc.add_paragraph("Generated for: #{report.user.name}")
      doc.add_paragraph("Goal: #{report.research_session.user_goal}")
      doc.add_paragraph("")
      
      report.report_content.split("\n").each do |line|
        if line.start_with?("# ")
          doc.add_paragraph(line.gsub("# ", ""), style: 'Heading 1')
        elsif line.start_with?("## ")
          doc.add_paragraph(line.gsub("## ", ""), style: 'Heading 2')
        elsif line.start_with?("### ")
          doc.add_paragraph(line.gsub("### ", ""), style: 'Heading 3')
        else
          doc.add_paragraph(line)
        end
      end
      
      # Since docx gem is a bit limited in saving to buffer, 
      # we might need to save to a temp file and read it back
      temp_file = Tempfile.new(['report', '.docx'])
      doc.save(temp_file.path)
      content = File.binread(temp_file.path)
      temp_file.close
      temp_file.unlink
      content
    end
  end
end
