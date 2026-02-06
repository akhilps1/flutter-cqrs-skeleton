param(
  [Parameter(Mandatory = $true)]
  [string]$Feature
)

function To-PascalCase($text) {
  return ($text -split '[_\-]' | ForEach-Object {
    $_.Substring(0,1).ToUpper() + $_.Substring(1)
  }) -join ''
}

$featurePascal = To-PascalCase $Feature
$featureLower = $Feature.ToLower()





$base = "lib/features/$featureLower"

# -------------------------
# FOLDERS
# -------------------------
$dirs = @(
  "$base/presentation/bloc",
  "$base/presentation/pages",

  "$base/application/commands",
  "$base/application/queries",

  "$base/domain/entities",
  "$base/domain/repositories",

  "$base/infrastructure/repositories",
  "$base/infrastructure/datasources",
  "$base/infrastructure/models"
)

$dirs | ForEach-Object {
  New-Item -ItemType Directory -Force -Path $_ | Out-Null
}

# -------------------------
# FILE HELPERS
# -------------------------
function Write-File($path, $content) {
  if (-not (Test-Path $path)) {
    New-Item -ItemType File -Path $path | Out-Null
    Set-Content -Path $path -Value $content
  }
}

# -------------------------
# BLOC FILES
# -------------------------
Write-File `
  "$base/presentation/bloc/${featureLower}_bloc.dart" `
  @"
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '${featureLower}_event.dart';
part '${featureLower}_state.dart';
part '${featureLower}.freezed.dart';



class ${featurePascal}Bloc extends Bloc<${featurePascal}Event, ${featurePascal}State> {
  ${featurePascal}Bloc() : super(${featurePascal}State.initial()) {
    on<${featurePascal}Started>(_onStarted);
  }

  void _onStarted(
    ${featurePascal}Started event,
    Emitter<${featurePascal}State> emit,
  ) {
    // TODO: implement logic
  }
}
"@

$eventClass = "${featurePascal}Event"
$eventStarted = "${featurePascal}Started"

Write-File `
"$base/presentation/bloc/${featureLower}_event.dart" `
@"
part of '${featureLower}_bloc.dart';

@freezed
class $eventClass with _`$$eventClass {
  const factory $eventClass.started() = $eventStarted;
}
"@


$stateClass = "${featurePascal}State"

Write-File `
"$base/presentation/bloc/${featureLower}_state.dart" `
@"
part of '${featureLower}_bloc.dart';

@freezed
abstract class $stateClass with _`$$stateClass {
  const factory $stateClass() = _${stateClass};

  factory $stateClass.initial() => const $stateClass();
}
"@


# -------------------------
# PAGE
# -------------------------
Write-File `
  "$base/presentation/pages/${featureLower}_page.dart" `
  @"
import 'package:flutter/material.dart';

class ${featurePascal}Page extends StatelessWidget {
  const ${featurePascal}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('${featurePascal} Page'),
      ),
    );
  }
}
"@

# -------------------------
# DOMAIN
# -------------------------
Write-File `
  "$base/domain/entities/${featureLower}_entity.dart" `
  @"
class ${featurePascal} {
  final String id;

  ${featurePascal}({required this.id});
}
"@

Write-File `
  "$base/domain/repositories/${featureLower}_repository.dart" `
  @"
abstract class ${featurePascal}Repository {
  Future<void> create(${featurePascal} entity);
}
"@

# -------------------------
# INFRASTRUCTURE
# -------------------------
Write-File `
  "$base/infrastructure/repositories/${featureLower}_repository_impl.dart" `
  @"
import 'package:injectable/injectable.dart';

import '../../domain/entities/${featureLower}_entity.dart';
import '../../domain/repositories/${featureLower}_repository.dart';

@lazySingleton
class ${featurePascal}RepositoryImpl implements ${featurePascal}Repository {
  @override
  Future<void> create(${featurePascal} entity) async {
    // TODO: implement repository logic
    throw UnimplementedError();
  }
}
"@

Write-File `
  "$base/infrastructure/datasources/${featureLower}_local_datasource.dart" `
  @"
import 'package:injectable/injectable.dart';

@lazySingleton
class ${featurePascal}LocalDataSource {
  // TODO: implement local datasource
}
"@

Write-File `
  "$base/infrastructure/datasources/${featureLower}_remote_datasource.dart" `
  @"
import 'package:injectable/injectable.dart';

@lazySingleton
class ${featurePascal}RemoteDataSource {
  // TODO: implement remote datasource
}
"@

Write-File `
  "$base/infrastructure/models/${featureLower}_model.dart" `
  @"
class ${featurePascal}Model {
  final String id;

  ${featurePascal}Model({required this.id});
}
"@

Write-Host "✅ Feature '$featureLower' created with Dart boilerplate"
