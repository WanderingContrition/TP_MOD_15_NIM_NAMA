import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/watch_item.dart';

class WatchController {
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  CollectionReference get _watchRef {
    // IS: Firestore reference not resolved
    // FS: Firestore collection reference for current user's watchlist

    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('watchlist');
  }

  Future<void> addWatch(String title, String genre) async {
    // IS: Watch item not stored
    // FS: New watch item stored in Firestore

    await _watchRef.add({
      'title': title,
      'genre': genre,
      'status': 'Watching',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<WatchItem>> streamWatchList() {
    // IS: Watch list data not retrieved
    // FS: Realtime watch list stream returned

    return _watchRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return WatchItem.fromFirestore(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  Future<void> updateWatch(
    String id,
    String newTitle,
    String newGenre,
    String newStatus,
  ) async {
    // IS: Watch item exists with old data
    // FS: Watch item updated in Firestore with new values

    await _watchRef.doc(id).update({
      'title': newTitle,
      'genre': newGenre,
      'status': newStatus,
    });
  }

  Future<void> deleteWatch(String id) async {
    // IS: Watch item exists
    // FS: Watch item deleted from Firestore

    await _watchRef.doc(id).delete();
  }
}
