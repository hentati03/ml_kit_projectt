import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/scan_result_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Save scan result to Firestore
  Future<void> saveScanResult(ScanResult result) async {
    try {
      await _firestore
          .collection('scan_results')
          .doc(result.id)
          .set(result.toMap());
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw Exception('Permission denied. Please sign in again.');
      }
      print('Error saving scan result: $e');
      rethrow;
    } catch (e) {
      print('Error saving scan result: $e');
      rethrow;
    }
  }

  // Get user's scan history
  Stream<List<ScanResult>> getUserHistory(String userId) {
    return _firestore
        .collection('scan_results')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ScanResult.fromMap(doc.data()))
          .toList();
    });
  }

  // Delete a scan result
  Future<void> deleteScanResult(String resultId) async {
    try {
      await _firestore.collection('scan_results').doc(resultId).delete();
    } catch (e) {
      print('Error deleting scan result: $e');
      rethrow;
    }
  }

  // Delete all user's scan results
  Future<void> clearUserHistory(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('scan_results')
          .where('userId', isEqualTo: userId)
          .get();

      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      print('Error clearing history: $e');
      rethrow;
    }
  }
}