import 'package:app/core/cqrs/query_handler.dart';
import 'package:app/features/chat/application/queries/get_messages/get_messages_query.dart';
import 'package:app/features/chat/domain/entities/message.dart';

class GetMessagesHandler
    implements QueryHandler<GetMessagesQuery, Stream<List<Message>>> {
  GetMessagesHandler();

  @override
  Stream<List<Message>> handle(GetMessagesQuery query) async* {
    yield [];
  }
}
