// import 'package:flutter/material.dart';
// import '../models/product_metadata.dart';
// import 'manager_detail_screen.dart';

// class ManagerCard extends StatelessWidget {
//   final ProductManager manager;

//   const ManagerCard({required this.manager});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: ListTile(
//         leading: CircleAvatar(backgroundImage: AssetImage(manager.image)),
//         title: Text(manager.name),
//         subtitle: Text(manager.role),
//         trailing: Icon(Icons.chevron_right),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ManagerDetailScreen(manager: manager),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
