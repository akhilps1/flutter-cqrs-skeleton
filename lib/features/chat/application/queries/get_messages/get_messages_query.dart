import 'package:app/core/cqrs/query.dart';
import 'package:app/features/chat/domain/entities/message.dart';

class GetMessagesQuery extends Query<Stream<List<Message>>> {
  final String rooId;

  GetMessagesQuery(this.rooId);
}
