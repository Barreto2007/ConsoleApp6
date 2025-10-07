class Message {
  final String id;
  final String senderId;
  final String recipientId;
  final String subject;
  final String body;
  final DateTime sentDate;
  final bool isRead;

  Message({
    required this.id,
    required this.senderId,
    required this.recipientId,
    required this.subject,
    required this.body,
    required this.sentDate,
    this.isRead = false,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      senderId: json['remetente_id'],
      recipientId: json['destinatario_id'],
      subject: json['assunto'],
      body: json['corpo'],
      sentDate: DateTime.parse(json['data_envio']),
      isRead: json['lido'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'remetente_id': senderId,
      'destinatario_id': recipientId,
      'assunto': subject,
      'corpo': body,
      'data_envio': sentDate.toIso8601String(),
      'lido': isRead,
    };
  }
}