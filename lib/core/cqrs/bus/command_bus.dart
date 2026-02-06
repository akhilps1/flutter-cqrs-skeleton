import 'package:app/core/cqrs/command.dart';
import 'package:app/core/cqrs/command_handler.dart';
import 'package:injectable/injectable.dart';

@singleton
class CommandBus {
  final Map<Type, CommandHandler> _handlers;

  CommandBus(this._handlers);

  Future<void> dispatch(Command command) async {
    final handler = _handlers[command.runtimeType];
    if (handler == null) {
      throw Exception('No handler for ${command.runtimeType}');
    }
    await handler.handle(command);
  }
}
