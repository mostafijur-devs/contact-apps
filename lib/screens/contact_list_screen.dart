// // lib/screens/contact_detail_screen.dart
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/contact_provider.dart';
// import '../models/contact.dart';
//
// class ContactDetailScreen extends StatefulWidget {
//   final Contact? contact; // যদি সম্পাদনা করা হয়, তাহলে কন্টাক্ট অবজেক্ট থাকবে
//
//   const ContactDetailScreen({super.key, this.contact});
//
//   @override
//   State<ContactDetailScreen> createState() => _ContactDetailScreenState();
// }
//
// class _ContactDetailScreenState extends State<ContactDetailScreen> {
//   final _formKey = GlobalKey<FormState>(); // ফর্মের স্টেট পরিচালনার জন্য
//   late TextEditingController _nameController;
//   late TextEditingController _phoneController;
//   late TextEditingController _emailController;
//
//   @override
//   void initState() {
//     super.initState();
//     // কন্ট্রোলারগুলো ইনিশিয়ালাইজ করা এবং যদি কন্টাক্ট থাকে তবে ডেটা দিয়ে পূরণ করা
//     _nameController = TextEditingController(text: widget.contact?.name ?? '');
//     _phoneController = TextEditingController(text: widget.contact?.phone ?? '');
//     _emailController = TextEditingController(text: widget.contact?.email ?? '');
//   }
//
//   @override
//   void dispose() {
//     // কন্ট্রোলারগুলো ডিসপোজ করা
//     _nameController.dispose();
//     _phoneController.dispose();
//     _emailController.dispose();
//     super.dispose();
//   }
//
//   void _saveContact() {
//     if (_formKey.currentState!.validate()) {
//       final String name = _nameController.text.trim();
//       final String phone = _phoneController.text.trim();
//       final String email = _emailController.text.trim();
//
//       if (name.isEmpty || phone.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('নাম এবং ফোন নম্বর আবশ্যক')),
//         );
//         return;
//       }
//
//       final Contact newContact = Contact(
//         id: widget.contact?.id, // যদি সম্পাদনা করা হয়, আইডি ব্যবহার করা হবে
//         name: name,
//         phone: phone,
//         email: email.isNotEmpty ? email : null,
//       );
//
//       final contactProvider =
//       Provider.of<ContactProvider>(context, listen: false);
//
//       if (widget.contact == null) {
//         // নতুন কন্টাক্ট যোগ করা
//         contactProvider.addContact(newContact);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('কন্টাক্ট সফলভাবে যোগ করা হয়েছে')),
//         );
//       } else {
//         // বিদ্যমান কন্টাক্ট আপডেট করা
//         contactProvider.updateContact(newContact);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('কন্টাক্ট সফলভাবে আপডেট করা হয়েছে')),
//         );
//       }
//       Navigator.pop(context); // পূর্ববর্তী স্ক্রিনে ফিরে যাওয়া
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.contact == null ? 'নতুন কন্টাক্ট যোগ করুন' : 'কন্টাক্ট সম্পাদনা করুন'),
//         backgroundColor: Colors.blueAccent,
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: <Widget>[
//               TextFormField(
//                 controller: _nameController,
//                 decoration: InputDecoration(
//                   labelText: 'নাম',
//                   hintText: 'কন্টাক্টের নাম লিখুন',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   prefixIcon: const Icon(Icons.person),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'নাম আবশ্যক';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _phoneController,
//                 decoration: InputDecoration(
//                   labelText: 'ফোন নম্বর',
//                   hintText: 'ফোন নম্বর লিখুন',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   prefixIcon: const Icon(Icons.phone),
//                 ),
//                 keyboardType: TextInputType.phone,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'ফোন নম্বর আবশ্যক';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _emailController,
//                 decoration: InputDecoration(
//                   labelText: 'ইমেল',
//                   hintText: 'ইমেল ঠিকানা লিখুন (ঐচ্ছিক)',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   prefixIcon: const Icon(Icons.email),
//                 ),
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton.icon(
//                 onPressed: _saveContact,
//                 icon: Icon(widget.contact == null ? Icons.add : Icons.save),
//                 label: Text(widget.contact == null ? 'যোগ করুন' : 'আপডেট করুন'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   textStyle: const TextStyle(fontSize: 18),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
