import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<DocumentReference> addDocument(String collectionPath, Map<String, dynamic> data) async {
    try {
      return await _firestore.collection(collectionPath).add(data);
    } catch (e) {
      throw Exception('Failed to add document: $e');
    }
  }

  Future<void> setDocument(String documentPath, Map<String, dynamic> data) async {
    try {
      await _firestore.doc(documentPath).set(data);
    } catch (e) {
      throw Exception('Failed to set document: $e');
    }
  }

  Future<DocumentSnapshot> getDocument(String documentPath) async {
    try {
      return await _firestore.doc(documentPath).get();
    } catch (e) {
      throw Exception('Failed to get document: $e');
    }
  }

  Future<QuerySnapshot> getDocuments(String collectionPath, {
    String? orderBy,
    bool descending = false,
    int? limit,
    Query? whereQuery,
  }) async {
    try {
      Query query = _firestore.collection(collectionPath);
      
      if (whereQuery != null) {
        query = whereQuery;
      }
      
      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }
      
      if (limit != null) {
        query = query.limit(limit);
      }
      
      return await query.get();
    } catch (e) {
      throw Exception('Failed to get documents: $e');
    }
  }

  Future<void> updateDocument(String documentPath, Map<String, dynamic> data) async {
    try {
      await _firestore.doc(documentPath).update(data);
    } catch (e) {
      throw Exception('Failed to update document: $e');
    }
  }

  Future<void> deleteDocument(String documentPath) async {
    try {
      await _firestore.doc(documentPath).delete();
    } catch (e) {
      throw Exception('Failed to delete document: $e');
    }
  }

  Stream<QuerySnapshot> streamDocuments(String collectionPath, {
    String? orderBy,
    bool descending = false,
    int? limit,
    Query? whereQuery,
  }) {
    Query query = _firestore.collection(collectionPath);
    
    if (whereQuery != null) {
      query = whereQuery;
    }
    
    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }
    
    if (limit != null) {
      query = query.limit(limit);
    }
    
    return query.snapshots();
  }

  Stream<DocumentSnapshot> streamDocument(String documentPath) {
    return _firestore.doc(documentPath).snapshots();
  }

  Query createWhereQuery(String collectionPath, String field, String operator, dynamic value) {
    return _firestore.collection(collectionPath).where(field, isEqualTo: value);
  }

  Future<void> batchWrite(List<Future<void>> operations) async {
    try {
      for (final operation in operations) {
        await operation;
      }
    } catch (e) {
      throw Exception('Failed to execute batch write: $e');
    }
  }
}
