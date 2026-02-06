import 'package:app/core/cqrs/query.dart';
import 'package:app/core/cqrs/query_handler.dart';
import 'package:injectable/injectable.dart';

@singleton
class QueryBus {
  final Map<Type, QueryHandler> _handlers;

  QueryBus(this._handlers);

  R ask<Q extends Query<R>, R>(Q query) {
    final handler = _handlers[query.runtimeType];
    if (handler == null) {
      throw Exception('No handler for ${query.runtimeType}');
    }

    return (handler as QueryHandler<Q, R>).handle(query);
  }
}
