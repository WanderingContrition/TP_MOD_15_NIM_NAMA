class WatchItem {
  final String id;
  final String title;
  final String genre;
  final String status;

  WatchItem({
    required this.id,
    required this.title,
    required this.genre,
    required this.status,
  });

  factory WatchItem.fromFirestore(
    Map<String, dynamic> data,
    String documentId,
  ) {
    // IS: Firestore document not converted
    // FS: Firestore document mapped into WatchItem object

    return WatchItem(
      id: documentId,
      title: data['title'],
      genre: data['genre'],
      status: data['status'],
    );
  }
}
