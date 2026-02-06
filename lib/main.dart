import 'package:app/core/cqrs/bus/query_bus.dart';
import 'package:app/features/chat/application/queries/get_messages/get_messages_handler.dart';
import 'package:app/features/chat/application/queries/get_messages/get_messages_query.dart';
import 'package:flutter/material.dart';

void main() {
  final d = QueryBus({GetMessagesQuery: GetMessagesHandler()});

  runApp(MainApp(queryBus: d));
}

class MainApp extends StatefulWidget {
  const MainApp({super.key, required this.queryBus});
  final QueryBus queryBus;
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    final a = widget.queryBus.ask(GetMessagesQuery('0'));

    a.listen((data) {
      print(data);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
