Table users {
  user_id int [pk]
  name varchar
  email varchar
  password varchar
  phone varchar
  role varchar
  created_at timestamp
}

Table doctors {
  doctor_id int [pk]
  user_id int [ref: > users.user_id]
  specialization varchar
  experience_years int
  consultation_fee decimal
  bio text
  profile_image varchar
}

Table patients {
  patient_id int [pk]
  user_id int [ref: > users.user_id]
  age int
  gender varchar
  medical_notes text
}

Table doctor_availability {
  availability_id int [pk]
  doctor_id int [ref: > doctors.doctor_id]
  date date
  start_time time
  end_time time
  is_available boolean
}

Table appointments {
  appointment_id int [pk]
  doctor_id int [ref: > doctors.doctor_id]
  patient_id int [ref: > patients.patient_id]
  appointment_date date
  start_time time
  end_time time
  status varchar
  reason text
  created_at timestamp
}

Table chat_messages {
  message_id int [pk]
  appointment_id int [ref: > appointments.appointment_id]
  sender_id int [ref: > users.user_id]
  message_text text
  sent_at timestamp
}

Table notifications {
  notification_id int [pk]
  user_id int [ref: > users.user_id]
  message text
  type varchar
  is_read boolean
  created_at timestamp
}