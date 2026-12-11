import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

typedef Json = Map<String, dynamic>;
typedef FromDoc<T> = T Function(String id, Json data);
typedef QueryBuilder = Query<Json> Function(Query<Json> query);

/// DataRepository component: the single gateway to Firestore & Storage.
///
/// Firestore offline persistence (enabled in `bootstrap`) provides the
/// offline cache & automatic sync required by NFR-7 / NFR-10.
class DataRepository {
  DataRepository(this._db, this._storage);

  final FirebaseFirestore _db;
  final FirebaseStorage _storage;

  FirebaseFirestore get db => _db;

  CollectionReference<Json> col(String path) => _db.collection(path);
  DocumentReference<Json> doc(String path) => _db.doc(path);

  // ---------------- Reads ----------------

  Stream<List<T>> watchCollection<T>(
    String path,
    FromDoc<T> fromDoc, {
    QueryBuilder? query,
  }) {
    Query<Json> q = col(path);
    if (query != null) q = query(q);
    return q.snapshots().map(
      (s) => s.docs.map((d) => fromDoc(d.id, d.data())).toList(),
    );
  }

  Future<List<T>> getCollection<T>(
    String path,
    FromDoc<T> fromDoc, {
    QueryBuilder? query,
  }) async {
    Query<Json> q = col(path);
    if (query != null) q = query(q);
    final s = await q.get();
    return s.docs.map((d) => fromDoc(d.id, d.data())).toList();
  }

  Stream<T?> watchDoc<T>(String path, FromDoc<T> fromDoc) => doc(
    path,
  ).snapshots().map((d) => d.exists ? fromDoc(d.id, d.data()!) : null);

  Future<T?> getDoc<T>(String path, FromDoc<T> fromDoc) async {
    final d = await doc(path).get();
    return d.exists ? fromDoc(d.id, d.data()!) : null;
  }

  // ---------------- Writes ----------------

  /// Creates a document with an auto id and returns that id. The write is
  /// queued locally when offline, so we don't await the server round-trip.
  String add(String collectionPath, Json data) {
    final ref = col(collectionPath).doc();
    ref.set(data);
    return ref.id;
  }

  /// Reserves a new id without writing.
  String newId(String collectionPath) => col(collectionPath).doc().id;

  Future<void> set(String docPath, Json data, {bool merge = true}) =>
      doc(docPath).set(data, SetOptions(merge: merge));

  Future<void> update(String docPath, Json data) => doc(docPath).update(data);

  Future<void> delete(String docPath) => doc(docPath).delete();

  /// Deletes every document of a collection in batches of 400.
  Future<void> deleteCollection(String path) async {
    while (true) {
      final snap = await col(path).limit(400).get();
      if (snap.docs.isEmpty) return;
      final batch = _db.batch();
      for (final d in snap.docs) {
        batch.delete(d.reference);
      }
      await batch.commit();
    }
  }

  Future<int> count(Query<Json> query) async {
    final agg = await query.count().get();
    return agg.count ?? 0;
  }

  // ---------------- Storage ----------------

  /// Uploads [file] and returns `(storagePath, downloadUrl)`.
  Future<({String path, String url})> uploadFile(
    String storagePath,
    File file, {
    String? contentType,
  }) async {
    final ref = _storage.ref(storagePath);
    await ref.putFile(
      file,
      contentType == null ? null : SettableMetadata(contentType: contentType),
    );
    return (path: storagePath, url: await ref.getDownloadURL());
  }

  Future<void> deleteFile(String storagePath) async {
    try {
      await _storage.ref(storagePath).delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') rethrow;
    }
  }

  Future<void> deleteFolder(String folder) async {
    final list = await _storage.ref(folder).listAll();
    for (final item in list.items) {
      await item.delete();
    }
  }
}
