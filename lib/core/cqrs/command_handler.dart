import 'package:app/core/cqrs/command.dart';

abstract class CommandHandler<C extends Command> {
  Future<void> handle(C command);
}
