// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../cqrs/bus/command_bus.dart' as _i451;
import '../cqrs/bus/query_bus.dart' as _i147;
import '../cqrs/command.dart' as _i266;
import '../cqrs/command_handler.dart' as _i981;
import '../cqrs/query.dart' as _i285;
import '../cqrs/query_handler.dart' as _i798;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  gh.singleton<_i451.CommandBus>(
    () =>
        _i451.CommandBus(gh<Map<Type, _i981.CommandHandler<_i266.Command>>>()),
  );
  gh.singleton<_i147.QueryBus>(
    () => _i147.QueryBus(
      gh<Map<Type, _i798.QueryHandler<_i285.Query<dynamic>, dynamic>>>(),
    ),
  );
  return getIt;
}
