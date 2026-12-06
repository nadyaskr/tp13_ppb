import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
