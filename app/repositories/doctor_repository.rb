class DoctorRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @doctors = []

    load_csv
  end

  def find(doctor_id)
    @doctors.find { |doctor| doctor.id == doctor_id }
  end

  private

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i

      doctor = Doctor.new(row)
      @doctors << doctor
    end
  end
end
