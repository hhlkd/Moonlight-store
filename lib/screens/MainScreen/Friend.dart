// import 'package:flutter/material.dart';
// import 'package:moonlight_store/screens/Chat_Screen/Chat_screen.dart';
// class Friend {
//   final String id;
//   final String name;
//   final String? image;
//   final String? lastMessage;
//   final DateTime? lastMessageTime;
//   final bool isOnline;
//   final bool isShopOwner;
//   Friend({
//     required this.id,
//     required this.name,
//     this.image,
//     this.lastMessage,
//     this.lastMessageTime,
//     this.isOnline = false,
//     this.isShopOwner = false,
//   });
// }
// class FriendsListScreen extends StatefulWidget {
//   const FriendsListScreen({super.key});
//   @override
//   State<FriendsListScreen> createState() => _FriendsListScreenState();
// }

// class _FriendsListScreenState extends State<FriendsListScreen> {
//   final List<Friend> _friends = [
//     Friend(
//       id: '1',
//       name: 'Sheila Lemke',
//       lastMessage: 'Lorem Ipsum is simply dummy text...',
//       lastMessageTime: DateTime.now().subtract(const Duration(minutes: 30)),
//       isOnline: true,
//     ),
//     Friend(
//       id: '2',
//       name: 'Esther Howard',
//       lastMessage: 'Thanks for your order!',
//       lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
//     ),
//     Friend(
//       id: '3',
//       name: 'Carla Schoen',
//       lastMessage: 'Your package has been shipped',
//       lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
//       isShopOwner: true,
//     ),
//     Friend(
//       id: '4',
//       name: 'Katie Bergnaum',
//       lastMessage: 'Good Morning!',
//       lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
//     ),
//   ];

//   void _openChat(Friend friend) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder:
//             (context) => ChatScreen(
//               friendId: friend.id,
//               friendName: friend.name,
//               friendImage: friend.image,
//               isShopOwner: friend.isShopOwner, userId: '',
//             ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Chats'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search),
//             onPressed: () {
//               // Implement search
//             },
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         itemCount: _friends.length,
//         itemBuilder: (context, index) {
//           final friend = _friends[index];
//           return ListTile(
//             leading: CircleAvatar(
//               backgroundColor: Colors.grey[300],
//               child: Text(friend.name.substring(0, 1)),
//             ),
//             title: Text(friend.name),
//             subtitle: Text(
//               friend.lastMessage ?? '',
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             trailing: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   _formatTime(friend.lastMessageTime),
//                   style: TextStyle(color: Colors.grey[500], fontSize: 12),
//                 ),
//                 if (friend.isOnline)
//                   Container(
//                     margin: const EdgeInsets.only(top: 4),
//                     width: 10,
//                     height: 10,
//                     decoration: BoxDecoration(
//                       color: Colors.green,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                   ),
//               ],
//             ),
//             onTap: () => _openChat(friend),
//           );
//         },
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Wallet'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart),
//             label: 'Cart',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//         currentIndex: 3,
//         onTap: (index) {
//           // Handle navigation
//         },
//       ),
//     );
//   }

//   String _formatTime(DateTime? time) {
//     if (time == null) return '';

//     final now = DateTime.now();
//     if (now.difference(time).inDays > 1) {
//       return '${time.day}/${time.month}';
//     } else if (now.difference(time).inDays == 1) {
//       return 'Yesterday';
//     } else {
//       final hour = time.hour > 12 ? time.hour - 12 : time.hour;
//       final period = time.hour >= 12 ? 'pm' : 'am';
//       return '$hour:${time.minute.toString().padLeft(2, '0')} $period';
//     }
//   }
// }
