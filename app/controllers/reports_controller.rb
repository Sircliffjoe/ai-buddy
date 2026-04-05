class ReportsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_session
  before_action :set_report, only: [ :show, :download_pdf, :download_docx ]

  def show
  end

  def download_pdf
    send_data ExportService::Pdf.call(@report),
              filename: "research_report_#{@session.id}.pdf",
              type: "application/pdf"
  end

  def download_docx
    send_data ExportService::Docx.call(@report),
              filename: "research_report_#{@session.id}.docx",
              type: "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
  end

  def create
    @report_notes = params[:report_notes]
    service = Ai::ReportBuilderService.new(@session, @report_notes)

    begin
      @report_content = service.call
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to research_session_report_path(@session), notice: "Report built successfully!" }
      end
    rescue => e
      flash[:alert] = "Report Building Error: #{e.message}"
      redirect_to research_session_path(@session)
    end
  end

  private

  def set_report
    @report = @session.generated_report
  end

  def set_session
    @session = current_user.research_sessions.find(params[:research_session_id])
  end
end
