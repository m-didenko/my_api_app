class ReportsController < ApplicationController
  def search
    reports = Report.where("report_type = '#{params[:type]}'")

    render json: reports.map { |report|
      { id: report.id, name: report.name, report_type: report.report_type, patient_id: report.patient_id }
    }
  end
end
