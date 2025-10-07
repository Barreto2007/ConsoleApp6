enum AppointmentStatus { pending, confirmed, canceled }

class Appointment {
  final String id;
  final String studentId;
  final String? instructorId;
  final DateTime date;
  final AppointmentStatus status;

  Appointment({
    required this.id,
    required this.studentId,
    this.instructorId,
    required this.date,
    required this.status,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      studentId: json['aluno_id'],
      instructorId: json['instrutor_id'],
      date: DateTime.parse(json['data'] + ' ' + json['hora']),
      status: _mapAppointmentStatus(json['status']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'aluno_id': studentId,
      'instrutor_id': instructorId,
      'data': date.toIso8601String().split('T').first,
      'hora': date.toIso8601String().split('T').last.substring(0, 5),
      'status': status.toString().split('.').last,
    };
  }

  static AppointmentStatus _mapAppointmentStatus(String status) {
    switch (status.toLowerCase()) {
      case 'confirmado':
        return AppointmentStatus.confirmed;
      case 'cancelado':
        return AppointmentStatus.canceled;
      default:
        return AppointmentStatus.pending;
    }
  }
}