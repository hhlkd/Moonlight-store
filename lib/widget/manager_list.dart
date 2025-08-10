// import 'package:flutter/material.dart';
// import 'package:moonlight_store/screens/Wishlist_screen/ProductService.dart';
// import '../models/product_metadata.dart';
// import 'manager_card.dart';

// class ManagerList extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<ProductMetadata>(
//       future: ProductService.loadMetadata(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }

//         if (snapshot.hasError) {
//           return Center(child: Text('Error loading managers'));
//         }

//         return ListView.builder(
//           itemCount: snapshot.data?.managers.length ?? 0,
//           itemBuilder: (context, index) {
//             final manager = snapshot.data!.managers[index];
//             return ManagerCard(manager: manager);
//           },
//         );
//       },
//     );
//   }
// }
