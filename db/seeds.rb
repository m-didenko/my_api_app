# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

physicians = [
  { name: "Dr. Alice Nguyen", specialty: "Cardiology" },
  { name: "Dr. Ben Okafor", specialty: "Radiology" },
  { name: "Dr. Carmen Ruiz", specialty: "General Practice" },
].map { |attrs| Physician.find_or_create_by!(name: attrs[:name]) { |p| p.specialty = attrs[:specialty] } }

patients = [
  { name: "John Smith", dob: Date.new(1985, 3, 12), phone_number: "555-0101" },
  { name: "Maria Garcia", dob: Date.new(1990, 7, 24), phone_number: "555-0102" },
  { name: "Wei Chen", dob: Date.new(1978, 11, 2), phone_number: "555-0103" },
  { name: "Priya Patel", dob: Date.new(2001, 1, 30), phone_number: "555-0104" },
].map { |attrs| Patient.find_or_create_by!(name: attrs[:name]) { |p| p.dob = attrs[:dob]; p.phone_number = attrs[:phone_number] } }

reports = [
  { name: "Blood Panel", report_type: "lab", patient: patients[0], physician: physicians[0] },
  { name: "Chest X-Ray", report_type: "imaging", patient: patients[0], physician: physicians[1] },
  { name: "Annual Checkup", report_type: "general", patient: patients[1], physician: physicians[2] },
  { name: "MRI Scan", report_type: "imaging", patient: patients[2], physician: physicians[1] },
  { name: "Cholesterol Test", report_type: "lab", patient: patients[2], physician: physicians[0] },
  # patients[3] (Priya Patel) intentionally has no reports
].map do |attrs|
  Report.find_or_create_by!(name: attrs[:name], patient: attrs[:patient]) do |r|
    r.report_type = attrs[:report_type]
    r.physician = attrs[:physician]
  end
end

notes = [
  { body: "Patient reports occasional dizziness.", notable: patients[0] },
  { body: "Follow up in 6 months.", notable: reports[0] },
  { body: "No abnormalities detected.", notable: reports[1] },
]
notes.each do |attrs|
  Note.find_or_create_by!(body: attrs[:body], notable: attrs[:notable])
end

puts "Seeded #{Physician.count} physicians, #{Patient.count} patients, #{Report.count} reports, #{Note.count} notes."
