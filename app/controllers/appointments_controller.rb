require_relative '../views/appointments_view'

class AppointmentsController
  def initialize(patient_repository, doctor_repository, appointment_repository)
    @patient_repository = patient_repository
    @doctor_repository = doctor_repository
    @appointment_repository = appointment_repository
    @view = AppointmentsView.new
  end

  def add
    doctor_id = @view.ask_for_doctor_id
    patient_id = @view.ask_for_patient_id
    appointment = Appointment.new
    appointment.doctor = @doctor_repository.find(doctor_id)
    appointment.patient = @patient_repository.find(patient_id)
    @appointment_repository.add(appointment)
  end
end
