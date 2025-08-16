require 'csv'

require_relative 'app/models/patient'
require_relative 'app/models/room'
require_relative 'app/models/doctor'
require_relative 'app/models/appointment'
require_relative 'app/repositories/patient_repository'
require_relative 'app/repositories/room_repository'
require_relative 'app/repositories/doctor_repository'
require_relative 'app/repositories/appointment_repository'
require_relative 'app/controllers/appointments_controller'

patients_csv = 'data/patients.csv'
rooms_csv = 'data/rooms.csv'
doctors_csv = 'data/doctors.csv'
appointments_csv = 'data/appointments.csv'

room_repository = RoomRepository.new(rooms_csv)
patient_repository = PatientRepository.new(patients_csv, room_repository)
doctor_repository = DoctorRepository.new(doctors_csv)
appointment_repository = AppointmentRepository.new(appointments_csv)

appointments_controller = AppointmentsController.new(patient_repository, doctor_repository, appointment_repository)

appointments_controller.add
