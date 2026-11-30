import 'package:material_ui/material_ui.dart';
import 'package:miapp1/screens/home_screen.dart';
import 'package:miapp1/screens/messages_screen.dart';
import 'package:miapp1/screens/profile_screen.dart';

void main() {
  runApp(const App());
}

/// Root widget of the app.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/messages',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/messages': (context) => const MessagesScreen(),
      },
    );
  }
}
