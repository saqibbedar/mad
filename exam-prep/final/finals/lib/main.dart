import 'package:material_ui/material_ui.dart';

import 'about.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext ctx) {
    return MaterialApp(
      title: 'Card App',
      debugShowCheckedModeBanner: false,
      // 1. Stack way Navigator.push/pop
      // home: HomeScreen(),

      // 2. routing way
      initialRoute: "/",
      routes: {'/': (_) => const HomeScreen(), "/about": (context) => const About()},
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// 1. Navigation stack way
  // @override
  // Widget build(BuildContext ctx) => Scaffold(
  //   body: Column(
  //     children: [
  //       Text("Home page"),
  //       const SizedBox(height: 16),
  //       ElevatedButton(onPressed: () {
  //         Navigator.push(ctx, MaterialPageRoute(builder: (_)=>const About()));
  //       }, child: Text("About page"))
  //     ],
  //   ),
  // );

  // 2. routing way
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, "/about");
        },
        child: Text("About page"),
      ),
    );
  }
}




/// Go router example
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'about.dart';

// void main() {
//   runApp(const App());
// }

// // 1. Define your routes
// final GoRouter _router = GoRouter(
//   initialLocation: '/',
//   routes: [
//     GoRoute(
//       path: '/',
//       builder: (context, state) => const HomeScreen(),
//     ),
//     GoRoute(
//       path: '/about',
//       builder: (context, state) => const About(),
//     ),
//   ],
// );

// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // 2. Use MaterialApp.router instead of MaterialApp
//     return MaterialApp.router(
//       title: 'Card App',
//       debugShowCheckedModeBanner: false,
//       routerConfig: _router,
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: ElevatedButton(
//           // 3. Navigate using context.go() or context.push()
//           onPressed: () => context.go('/about'),
//           child: const Text("About page"),
//         ),
//       ),
//     );
//   }
// }