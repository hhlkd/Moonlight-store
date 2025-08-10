// import 'package:flutter/material.dart';
// import 'package:moonlight_store/models/CartItem.dart';
// import 'package:moonlight_store/provider/CartProvider.dart';
// import 'package:provider/provider.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CartItemCard extends StatelessWidget {
//   final CartItem item;
//   final VoidCallback onRemove;

//   const CartItemCard({Key? key, required this.item, required this.onRemove})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final cart = Provider.of<CartProvider>(context, listen: false);

//     return Dismissible(
//       key: ValueKey(item.id),
//       direction: DismissDirection.endToStart,
//       background: Container(
//         color: Colors.red,
//         alignment: Alignment.centerRight,
//         padding: const EdgeInsets.only(right: 20),
//         child: const Icon(Icons.delete, color: Colors.white, size: 30),
//       ),
//       confirmDismiss: (direction) async {
//         return await showDialog(
//           context: context,
//           builder:
//               (ctx) => AlertDialog(
//                 title: const Text('Remove Item'),
//                 content: const Text(
//                   'Are you sure you want to remove this item from your cart?',
//                 ),
//                 actions: [
//                   TextButton(
//                     onPressed: () => Navigator.of(ctx).pop(false),
//                     child: const Text('Cancel'),
//                   ),
//                   TextButton(
//                     onPressed: () => Navigator.of(ctx).pop(true),
//                     child: const Text(
//                       'Remove',
//                       style: TextStyle(color: Colors.red),
//                     ),
//                   ),
//                 ],
//               ),
//         );
//       },
//       onDismissed: (direction) => onRemove(),
//       child: Card(
//         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         elevation: 2,
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Hero(
//                 tag: 'product-${item.id}-image',
//                 child: _buildProductImage(item.imageUrl),
//               ),

//               const SizedBox(width: 12),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             item.product.title,
//                             style: GoogleFonts.museoModerno(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         IconButton(
//                           icon: const Icon(Icons.close, size: 20),
//                           onPressed: onRemove,
//                         ),
//                       ],
//                     ),

//                     Text(
//                       item.product.brand,
//                       style: GoogleFonts.museoModerno(
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                     ),

//                     const SizedBox(height: 8),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           '\$${item.totalPrice.toStringAsFixed(2)}',
//                           style: GoogleFonts.museoModerno(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.deepPurple,
//                           ),
//                         ),

//                         Row(
//                           children: [
//                             IconButton(
//                               icon: const Icon(Icons.remove_circle_outline),
//                               color: Colors.grey,
//                               onPressed: () {
//                                 if (item.quantity > 1) {
//                                   cart.updateQuantity(
//                                     item.id,
//                                     item.quantity - 1,
//                                   );
//                                 } else {
//                                   onRemove();
//                                 }
//                               },
//                             ),

//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 4,
//                               ),
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.grey[300]!),
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               child: Text(
//                                 item.quantity.toString(),
//                                 style: GoogleFonts.museoModerno(fontSize: 16),
//                               ),
//                             ),

//                             IconButton(
//                               icon: const Icon(Icons.add_circle_outline),
//                               color: Colors.grey,
//                               onPressed:
//                                   () => cart.updateQuantity(
//                                     item.id,
//                                     item.quantity + 1,
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),

//                     if (item.selectedSize.isNotEmpty ||
//                         item.selectedColor.isNotEmpty) ...[
//                       const SizedBox(height: 8),
//                       Wrap(
//                         spacing: 8,
//                         children: [
//                           if (item.selectedSize.isNotEmpty)
//                             Chip(
//                               label: Text(
//                                 'Size: ${item.selectedSize}',
//                                 style: GoogleFonts.museoModerno(fontSize: 12),
//                               ),
//                               backgroundColor: Colors.grey[100],
//                             ),
//                           if (item.selectedColor.isNotEmpty)
//                             Chip(
//                               label: Text(
//                                 'Color: ${item.selectedColor}',
//                                 style: GoogleFonts.museoModerno(fontSize: 12),
//                               ),
//                               backgroundColor: Colors.grey[100],
//                             ),
//                         ],
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProductImage(String imageUrl) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(8),
//       child: Container(
//         width: 80,
//         height: 80,
//         color: Colors.grey[200],
//         child:
//             imageUrl.startsWith('http')
//                 ? CachedNetworkImage(
//                   imageUrl: imageUrl,
//                   width: 80,
//                   height: 80,
//                   fit: BoxFit.cover,
//                   placeholder:
//                       (context, url) => Center(
//                         child: CircularProgressIndicator(
//                           valueColor: AlwaysStoppedAnimation<Color>(
//                             Colors.deepPurple,
//                           ),
//                         ),
//                       ),
//                   errorWidget: (context, url, error) => _buildErrorWidget(),
//                 )
//                 : Image.asset(
//                   imageUrl,
//                   width: 80,
//                   height: 80,
//                   fit: BoxFit.cover,
//                   errorBuilder:
//                       (context, error, stackTrace) => _buildErrorWidget(),
//                 ),
//       ),
//     );
//   }

//   Widget _buildErrorWidget() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Icon(Icons.error, color: Colors.red, size: 24),
//         Text(
//           'Image failed to load',
//           style: GoogleFonts.museoModerno(fontSize: 10),
//         ),
//       ],
//     );
//   }
// }
