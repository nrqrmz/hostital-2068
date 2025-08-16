class AppointmentRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @appointments = []
    @next_id = 1
  end

  def add(appointment)
    appointment.id = @next_id
    @appointments << appointment

    save_csv
  end

  private

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << %w[id date doctor_id patient_id]
      @appointments.each do |appointment|
        csv << [appointment.id, appointment.date.strftime('%d/%m/%Y %H:%M'), appointment.doctor.id, appointment.patient.id]
      end
    end
  end
end
