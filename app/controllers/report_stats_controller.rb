class ReportStatsController < ApplicationController
  # Each handler receives a `Report` relation already scoped to one
  # report_type and returns the JSON-able summary for it.
  SUMMARY_HANDLERS = {
    "lab" => ->(scope) { { count: scope.count, latest_at: scope.maximum(:created_at) } },
    "imaging" => ->(scope) { { count: scope.count, patient_count: scope.distinct.count(:patient_id) } },
    "general" => ->(scope) { { count: scope.count } },
  }.freeze

  SUMMARY_HANDLERS.each_key do |type|
    define_method(:"#{type}_summary") do
      SUMMARY_HANDLERS.fetch(type).call(Report.where(report_type: type))
    end
  end

  def show
    method_name = :"#{params[:report_type]}_summary"

    if respond_to?(method_name, true)
      render json: send(method_name)
    else
      render json: { error: "unknown report_type" }, status: :bad_request
    end
  end

  private

  def method_missing(name, *args)
    if name.to_s.end_with?("_summary")
      type = name.to_s.delete_suffix("_summary")
      SUMMARY_HANDLERS.fetch(type) { super }.call(Report.where(report_type: type))
    else
      super
    end
  end

  def respond_to_missing?(name, include_private = false)
    name.to_s.end_with?("_summary") || super
  end
end
