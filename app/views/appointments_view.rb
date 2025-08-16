class AppointmentsView
  def ask_for_doctor_id
    puts 'What is the doctor id?'
    print '> '
    gets.chomp.to_i
  end

  def ask_for_patient_id
    puts 'What is the patient id?'
    print '> '
    gets.chomp.to_i
  end
end
