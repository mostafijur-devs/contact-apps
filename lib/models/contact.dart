// lib/models/contact.dart
class Contact {
  int? id; // কন্টাক্টের আইডি (ডেটাবেস দ্বারা স্বয়ংক্রিয়ভাবে তৈরি হবে)
  String name; // কন্টাক্টের নাম
  String phone; // কন্টাক্টের ফোন নম্বর
  String? email; // কন্টাক্টের ইমেল (ঐচ্ছিক)

  Contact({this.id, required this.name, required this.phone, this.email});

  // ডেটাবেসে সংরক্ষণের জন্য Contact অবজেক্টকে Map-এ রূপান্তর করে
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
    };
  }

  // ডেটাবেস থেকে প্রাপ্ত Map থেকে Contact অবজেক্ট তৈরি করে
  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
    );
  }
}
