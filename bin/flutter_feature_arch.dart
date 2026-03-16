import 'package:flutter_feature_arch/generators/feature_generator.dart';

void main(List<String> arguments) {

  /// HELP COMMAND
  if (arguments.isEmpty || arguments.contains('help')) {
    print('''
Flutter Feature Arch CLI

Commands:

create <feature_name>
create <feature_name> --getx
create <feature_name> --bloc

Examples:

dart run flutter_feature_arch create login
dart run flutter_feature_arch create login --getx
dart run flutter_feature_arch create payment --bloc
''');
    return;
  }

  /// CREATE COMMAND
  if (arguments[0] == 'create') {
    if (arguments.length < 2) {
      print('Please provide feature name.');
      return;
    }

    final featureName = arguments[1];

    String state = "default";

    if (arguments.contains('--getx')) {
      state = "getx";
    } else if (arguments.contains('--bloc')) {
      state = "bloc";
    }

    createFeature(featureName, state);
  } else {
    print('Unknown command. Run "flutter_feature_arch help"');
  }
}