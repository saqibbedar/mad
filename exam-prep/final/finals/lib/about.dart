import 'package:material_ui/material_ui.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Column(
        children: [
          Text("lorem ipsum dollar amit..."),
          ElevatedButton(
            onPressed: () {
              // 1. stack way used for moving and also it is used for routing way too
              Navigator.pop(context);
            },
            child: Text("Home page"),
          ),
        ],
      ),
    );
  }  
}


// Go router example
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class About extends StatelessWidget {
//   const About({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const Text("lorem ipsum dollar amit..."),
//           ElevatedButton(
//             // Safely returns to '/' without stacking duplicates
//             onPressed: () => context.go('/'),
//             child: const Text("Home page"),
//           ),
//         ],
//       ),
//     );
//   }
// }
