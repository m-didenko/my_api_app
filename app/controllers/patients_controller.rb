class PatientsController < ApplicationController
  def index
    patients = Patient.all

    render json: patients.map { |patient|
      {
        id: patient.id,
        name: patient.name,
        dob: patient.dob,
        phone_number: patient.phone_number,
        reports: patient.reports.map { |report|
          { id: report.id, name: report.name, report_type: report.report_type }
        }
      }
    }
  end
end
