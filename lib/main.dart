import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_last/main_widget.dart';

// void main() {
//   runApp(ProviderScope(child: MainApp()));
// }

//new series

final stringProvider = Provider<String>((ref) {
  return 'You are Abir Hasan Shuvo';
});

void main(List<String> args) {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String ourData = ref.read<String>(stringProvider);
    return Scaffold(
      body: Center(
        child: Text(ourData, style: TextStyle(fontSize: 19.0),),
      ),
    );
  }
}
