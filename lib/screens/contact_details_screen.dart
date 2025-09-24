// // lib/screens/contact_list_screen.dart
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/contact_provider.dart';
// import '../models/contact.dart';
// import 'contact_list_screen.dart';
//
//
// class ContactListScreen extends StatefulWidget {
//   const ContactListScreen({super.key});
//
//   @override
//   State<ContactListScreen> createState() => _ContactListScreenState();
// }
//
// class _ContactListScreenState extends State<ContactListScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // স্ক্রিন লোড হওয়ার সময় কন্টাক্ট লোড করা
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ContactProvider>(context, listen: false).loadContacts();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('আমার কন্টাক্টস'),
//         backgroundColor: Colors.blueAccent,
//         foregroundColor: Colors.white,
//       ),
//       body: Consumer<ContactProvider>(
//         builder: (context, contactProvider, child) {
//           if (contactProvider.contacts.isEmpty) {
//             return const Center(
//               child: Text(
//                 'কোনো কন্টাক্ট নেই। নতুন কন্টাক্ট যোগ করুন!',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//             );
//           }
//           return ListView.builder(
//             itemCount: contactProvider.contacts.length,
//             itemBuilder: (context, index) {
//               final contact = contactProvider.contacts[index];
//               return Card(
//                 margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 elevation: 3,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: ListTile(
//                   contentPadding: const EdgeInsets.all(10),
//                   leading: CircleAvatar(
//                     backgroundColor: Colors.blue.shade100,
//                     child: Text(
//                       contact.name[0].toUpperCase(),
//                       style: const TextStyle(
//                           fontWeight: FontWeight.bold, color: Colors.blue),
//                     ),
//                   ),
//                   title: Text(
//                     contact.name,
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(contact.phone),
//                       if (contact.email != null && contact.email!.isNotEmpty)
//                         Text(contact.email!),
//                     ],
//                   ),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.edit, color: Colors.green),
//                         onPressed: () {
//                           // কন্টাক্ট সম্পাদনার জন্য নেভিগেট করা
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   ContactDetailScreen(contact: contact),
//                             ),
//                           );
//                         },
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.delete, color: Colors.red),
//                         onPressed: () {
//                           // কন্টাক্ট মুছে ফেলার নিশ্চিতকরণ ডায়ালগ
//                           _showDeleteConfirmationDialog(context, contact.id!);
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           // নতুন কন্টাক্ট যোগ করার জন্য নেভিগেট করা
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//                 builder: (context) => const ContactDetailScreen()),
//           );
//         },
//         backgroundColor: Colors.blueAccent,
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
//
//   // কন্টাক্ট মুছে ফেলার নিশ্চিতকরণ ডায়ালগ
//   void _showDeleteConfirmationDialog(BuildContext context, int contactId) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           title: const Text('কন্টাক্ট মুছুন'),
//           content: const Text('আপনি কি নিশ্চিত যে আপনি এই কন্টাক্টটি মুছে ফেলতে চান?'),
//           actions: <Widget>[
//             TextButton(
//               child: const Text('না', style: TextStyle(color: Colors.grey)),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text('হ্যাঁ'),
//               onPressed: () {
//                 Provider.of<ContactProvider>(context, listen: false)
//                     .deleteContact(contactId);
//                 Navigator.of(context).pop();
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('কন্টাক্ট সফলভাবে মুছে ফেলা হয়েছে')),
//                 );
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
