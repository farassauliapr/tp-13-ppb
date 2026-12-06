import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // READ: Mengambil semua data users secara real-time
  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: false).snapshots();
  }

  // CREATE: Menambahkan data users ke dalam database
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}