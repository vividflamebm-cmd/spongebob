import 'package:cloud_firestore/cloud_firestore.dart';

typedef Fields = Map<String, dynamic>;

class Measurement {
  const Measurement({
    required this.tap,
    required this.hardness,
    required this.chlorine,
    required this.ph,
    required this.tds,
    this.score,
    this.recorded,
  });
  final String tap;
  final num hardness, chlorine, ph, tds;
  final int? score;
  final DateTime? recorded;

  factory Measurement.fromMap(Fields data) => Measurement(
    tap: data['tap'],
    hardness: data['hardness'],
    chlorine: data['chlorine'],
    ph: data['ph'],
    tds: data['tds'],
    score: data['score'],
    recorded: (data['recorded'] as Timestamp?)?.toDate(),
  );
  Fields toMap() => {
    'tap': tap,
    'hardness': hardness,
    'chlorine': chlorine,
    'ph': ph,
    'tds': tds,
    'score': score,
    'recorded': FieldValue.serverTimestamp(),
  };
}

abstract interface class PersonalStore {
  Stream<Fields> get profile;
  Stream<List<Measurement>> history(int count);
  Future<void> update(Fields fields);
  Future<void> bookmark(String id, bool save);
  Future<void> record(Measurement reading);
}

class FirestoreStore implements PersonalStore {
  FirestoreStore(this.db, String uid) : user = db.collection('users').doc(uid);
  final FirebaseFirestore db;
  final DocumentReference<Fields> user;
  CollectionReference<Fields> get readings => user.collection('readings');
  @override
  Stream<Fields> get profile =>
      user.snapshots().map((snapshot) => snapshot.data() ?? {});
  @override
  Stream<List<Measurement>> history(int count) => readings
      .orderBy('recorded', descending: true)
      .limit(count)
      .snapshots()
      .map((s) => s.docs.map((d) => Measurement.fromMap(d.data())).toList());
  @override
  Future<void> update(Fields fields) =>
      user.set(fields, SetOptions(merge: true));
  @override
  Future<void> bookmark(String id, bool save) => update({
    'products': save
        ? FieldValue.arrayUnion([id])
        : FieldValue.arrayRemove([id]),
  });
  @override
  Future<void> record(Measurement reading) =>
      readings.doc().set(reading.toMap());

  // Explicitly delete subcollection documents before removing the Auth identity.
  Future<void> clear() async {
    while (true) {
      final page = await readings
          .limit(400)
          .get(const GetOptions(source: Source.server));
      final batch = db.batch();
      for (final doc in page.docs) {
        batch.delete(doc.reference);
      }
      final last = page.docs.length < 400;
      if (last) batch.delete(user);
      await batch.commit();
      if (last) return;
    }
  }
}
