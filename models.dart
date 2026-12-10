class Specialty {
  final String id;
  String name;
  String clinicRoom;

  Specialty({
    required this.id,
    required this.name,
    required this.clinicRoom,
  });
}

class Doctor {
  final String id;
  String name;
  String specialtyId;
  String phone;
  String image;
  double monthlySalary;
  double consultationPercentage;

  Doctor({
    required this.id,
    required this.name,
    required this.specialtyId,
    required this.phone,
    this.image = '',
    this.monthlySalary = 0,
    this.consultationPercentage = 0,
  });
}

class Patient {
  final String id;
  String name;
  int age;
  String phone;
  String doctorId;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.phone,
    required this.doctorId,
  });
}

class Appointment {
  final String id;
  String patientId;
  String doctorId;
  String specialtyId;
  DateTime date;
  double fee;
  String status;
  bool isPaid;

  Appointment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.specialtyId,
    required this.date,
    required this.fee,
    this.status = 'محجوز',
    this.isPaid = false,
  });
}

class Expense {
  final String id;
  String title;
  double amount;
  DateTime date;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
  });
}

class Employee {
  final String id;
  String name;
  String role;
  double salary;

  Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.salary,
  });
}
