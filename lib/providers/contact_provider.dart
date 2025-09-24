// // lib/providers/contact_provider.dart
// import 'package:flutter/material.dart';
// import '../models/contact.dart';
// import '../services/db_helper.dart';
//
// class ContactProvider with ChangeNotifier {
//   List<Contact> _contacts = []; // কন্টাক্টের তালিকা
//   final DbHelper _dbHelper = DbHelper(); // ডেটাবেস হেল্পার ইনস্ট্যান্স
//
//   List<Contact> get contacts => _contacts; // কন্টাক্ট তালিকা প্রাপ্তির জন্য গেটার
//
//   // সমস্ত কন্টাক্ট লোড করা
//   Future<void> loadContacts() async {
//     _contacts = await _dbHelper.getContacts();
//     notifyListeners(); // শ্রোতাদের অবহিত করা
//   }
//
//   // নতুন কন্টাক্ট যোগ করা
//   Future<void> addContact(Contact contact) async {
//     await _dbHelper.insertContact(contact);
//     await loadContacts(); // ডেটাবেস থেকে নতুন তালিকা লোড করা
//   }
//
//   // কন্টাক্ট আপডেট করা
//   Future<void> updateContact(Contact contact) async {
//     await _dbHelper.updateContact(contact);
//     await loadContacts(); // ডেটাবেস থেকে নতুন তালিকা লোড করা
//   }
//
//   // কন্টাক্ট মুছে ফেলা
//   Future<void> deleteContact(int id) async {
//     await _dbHelper.deleteContact(id);
//     await loadContacts(); // ডেটাবেস থেকে নতুন তালিকা লোড করা
//   }
// }
