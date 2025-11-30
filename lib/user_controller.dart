import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> streamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }
}
