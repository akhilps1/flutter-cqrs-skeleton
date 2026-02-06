import 'package:app/core/cqrs/query.dart';

abstract class QueryHandler<Q extends Query<R>, R> {
  R handle(Q query);
}
