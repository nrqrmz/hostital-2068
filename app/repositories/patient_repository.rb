class PatientRepository
  def initialize(csv_filepath, room_repository)
    @csv_filepath = csv_filepath
    @room_repository = room_repository
    @patients = []
    @next_id = 1

    load_csv
  end

  def create(patient)
    patient.id = @next_id
    @patients << patient
    @next_id += 1

    save_csv
  end

  def find(patient_id)
    @patients.find { |patient| patient.id == patient_id }
  end

  private

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << %w[id name cured room_id]
      @patients.each do |patient|
        csv << [patient.id, patient.name, patient.cured, patient.room.id]
      end
    end
  end

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i
      row[:cured] = row[:cured] == 'true'

      patient = Patient.new(row)
      room = @room_repository.find(row[:room_id].to_i)
      room.add_patient(patient)
      @patients << patient
    end

    @next_id = @patients.empty? ? 1 : @patients.last.id + 1
  end
end
