import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:resepku/data/favorite_database.dart';
import 'package:resepku/models/favorite.dart';

/// Latihan 3 (bonus): FavoriteStore di Cloud Firestore.
/// Lokasi data: users/{uid}/favorites/{recipeId}, sehingga favorit
/// mengikuti akun, bukan HP.
class FirestoreFavoriteStore implements FavoriteStore {
  FirestoreFavoriteStore({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  // uid dibaca setiap kali dipakai, karena akun dapat berganti
  CollectionReference<Map<String, dynamic>> get _favorites {
    final uid = _auth.currentUser!.uid;
    return _db.collection('users').doc(uid).collection('favorites');
  }

  DocumentReference<Map<String, dynamic>> _doc(int id) =>
      _favorites.doc('$id');

  // READ: yang terbaru di atas, sama dengan FavoriteDatabase
  @override
  Future<List<Favorite>> getAll() async {
    final snapshot =
        await _favorites.orderBy('saved_at', descending: true).get();
    return snapshot.docs.map((doc) => Favorite.fromMap(doc.data())).toList();
  }

  // CREATE: dokumen dengan id yang sama ditimpa
  @override
  Future<void> insert(Favorite favorite) =>
      _doc(favorite.recipe.id).set(favorite.toMap());

  @override
  Future<void> updateNote(int id, String note) =>
      _doc(id).update({'note': note});

  // Tambah 1 di server, tanpa membaca nilai lama dulu
  @override
  Future<void> incrementCooked(int id) =>
      _doc(id).update({'cooked_count': FieldValue.increment(1)});

  @override
  Future<void> delete(int id) => _doc(id).delete();

  // Firestore tidak punya "hapus koleksi": hapus semua dokumen dalam satu batch
  @override
  Future<void> deleteAll() async {
    final snapshot = await _favorites.get();
    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
