part of 'support_ticket_bloc.dart';

@immutable
class SupportTicketEvent {}

class SupportTicketListEvent extends SupportTicketEvent {}

class SupportTicketChatEvent extends SupportTicketEvent {
  final String tId;

  SupportTicketChatEvent({required this.tId});
}

class SupportTicketChatDetailsEvent extends SupportTicketEvent {
  final String tId;

  SupportTicketChatDetailsEvent({required this.tId});
}

class SupportTicketUserSendMessageEvent extends SupportTicketEvent {
  final String tId;
  final String message;

  SupportTicketUserSendMessageEvent({
    required this.tId,
    required this.message,
  });
}

class SupportTicketUserSendFileEvent extends SupportTicketEvent {
  final String tId;
  final File file;

  SupportTicketUserSendFileEvent({
    required this.tId,
    required this.file,
  });
}

class UserGetTicketTokenEvent extends SupportTicketEvent {}

class UserTicketCategoriesEvent extends SupportTicketEvent {}

class UserTicketListEvent extends SupportTicketEvent {}

class UserMetaDataEvent extends SupportTicketEvent {}

class CreateTicketEvent extends SupportTicketEvent {
  final String subject;
  final String category;
  final String priority;
  final String message;
  final List<File>? files;

  CreateTicketEvent(
      {required this.subject,
      required this.category,
      required this.priority,
      required this.message,
      this.files});
}

class TicketDetailsEvent extends SupportTicketEvent {
  final String ticketId;

  TicketDetailsEvent({required this.ticketId});
}

class TicketMessageListEvent extends SupportTicketEvent {
  final String ticketId;

  TicketMessageListEvent({required this.ticketId});
}

class UserTicketMessageSendEvent extends SupportTicketEvent {
  final String ticketId;
  final String message;
  final List<File>? files;

  UserTicketMessageSendEvent(
      {required this.ticketId, required this.message, this.files});
}
