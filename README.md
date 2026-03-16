# Flutter Feature Arch

A CLI tool to generate **Clean Architecture feature modules** for Flutter applications.

This tool helps Flutter developers quickly scaffold a feature with a structured architecture including:

* Data layer
* Domain layer
* Presentation layer

It also supports multiple state management approaches like **GetX** and **Bloc**.

---

## Features

* Generate Clean Architecture feature structure
* Supports GetX controllers
* Supports Bloc architecture
* Simple CLI commands
* Works inside any Flutter project

---

## Installation

Activate the CLI globally:

```
dart pub global activate flutter_feature_arch
```

After activation you can run:

```
flutter_feature_arch
```

---

## Usage

Navigate to your Flutter project and run the following commands.

### Create a basic feature

```
flutter_feature_arch create login
```

This generates:

```
lib/
 └ features/
     └ login/
         ├ data/
         │   ├ models/
         │   ├ datasources/
         │   └ repositories/
         │
         ├ domain/
         │   ├ entities/
         │   ├ repositories/
         │   └ usecases/
         │
         └ presentation/
             ├ controllers/
             ├ pages/
             └ widgets/
```

---

### Create a feature using GetX

```
flutter_feature_arch create login --getx
```

This generates a GetX controller:

```
presentation/controllers/login_controller.dart
```

Example controller:

```
import 'package:get/get.dart';

class LoginController extends GetxController {

}
```

---

### Create a feature using Bloc

```
flutter_feature_arch create payment --bloc
```

This generates Bloc architecture:

```
presentation/bloc/
   payment_bloc.dart
   payment_event.dart
   payment_state.dart
```

Example Bloc:

```
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(PaymentInitial());
}
```

---

## Example

Inside a Flutter project run:

```
flutter_feature_arch create product --getx
```

Result:

```
lib/features/product
```

with full Clean Architecture structure.

---

## Requirements

* Dart SDK installed
* Flutter installed
* Run commands inside a Flutter project

---

## Contributing

Pull requests and suggestions are welcome.

---

## License

MIT
