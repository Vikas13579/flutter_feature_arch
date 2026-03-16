import 'dart:io';

void createFeature(String feature, String state) {
  final basePath = '${Directory.current.path}/lib/features/$feature';

  if (Directory(basePath).existsSync()) {
    print('Feature "$feature" already exists.');
    return;
  }

  List<String> folders = [
    '$basePath/data/models',
    '$basePath/data/datasources',
    '$basePath/data/repositories',
    '$basePath/domain/entities',
    '$basePath/domain/repositories',
    '$basePath/domain/usecases',
    '$basePath/presentation/pages',
    '$basePath/presentation/widgets',
  ];

  if (state == "bloc") {
    folders.add('$basePath/presentation/bloc');
  } else {
    folders.add('$basePath/presentation/controllers');
  }

  /// Create folders
  for (var folder in folders) {
    Directory(folder).createSync(recursive: true);
  }

  /// ENTITY
  createFile(
    '$basePath/domain/entities/${feature}_entity.dart',
    '''
class ${capitalize(feature)}Entity {

}
''',
  );

  /// MODEL
  createFile(
    '$basePath/data/models/${feature}_model.dart',
    '''
import '../../domain/entities/${feature}_entity.dart';

class ${capitalize(feature)}Model extends ${capitalize(feature)}Entity {

}
''',
  );

  /// REPOSITORY
  createFile(
    '$basePath/domain/repositories/${feature}_repository.dart',
    '''
abstract class ${capitalize(feature)}Repository {

}
''',
  );

  /// USECASE
  createFile(
    '$basePath/domain/usecases/${feature}_usecase.dart',
    '''
class ${capitalize(feature)}Usecase {

}
''',
  );

  /// STATE MANAGEMENT GENERATION
  if (state == "bloc") {

    /// BLOC FILE
    createFile(
      '$basePath/presentation/bloc/${feature}_bloc.dart',
      '''
import 'package:flutter_bloc/flutter_bloc.dart';
import '${feature}_event.dart';
import '${feature}_state.dart';

class ${capitalize(feature)}Bloc extends Bloc<${capitalize(feature)}Event, ${capitalize(feature)}State> {
  ${capitalize(feature)}Bloc() : super(${capitalize(feature)}Initial()) {

  }
}
''',
    );

    /// EVENT FILE
    createFile(
      '$basePath/presentation/bloc/${feature}_event.dart',
      '''
abstract class ${capitalize(feature)}Event {}

class ${capitalize(feature)}Started extends ${capitalize(feature)}Event {}
''',
    );

    /// STATE FILE
    createFile(
      '$basePath/presentation/bloc/${feature}_state.dart',
      '''
abstract class ${capitalize(feature)}State {}

class ${capitalize(feature)}Initial extends ${capitalize(feature)}State {}
''',
    );

  } else {

    /// GETX OR DEFAULT CONTROLLER
    String controllerTemplate;

    if (state == "getx") {
      controllerTemplate = '''
import 'package:get/get.dart';

class ${capitalize(feature)}Controller extends GetxController {

}
''';
    } else {
      controllerTemplate = '''
class ${capitalize(feature)}Controller {

}
''';
    }

    createFile(
      '$basePath/presentation/controllers/${feature}_controller.dart',
      controllerTemplate,
    );
  }

  /// PAGE
  createFile(
    '$basePath/presentation/pages/${feature}_page.dart',
    '''
class ${capitalize(feature)}Page {

}
''',
  );

  print('Feature "$feature" created with clean architecture.');
}

void createFile(String path, String content) {
  final file = File(path);
  file.createSync(recursive: true);
  file.writeAsStringSync(content);
}

String capitalize(String text) {
  return text[0].toUpperCase() + text.substring(1);
}