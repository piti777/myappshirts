import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class FirestoreService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String usersCollection = 'users';

  // Create user document in Firestore
  static Future<bool> createUserDocument({
    required String uid,
    required String email,
    required String name,
  }) async {
    final userData = {
      'uid': uid,
      'email': email,
      'name': name,
      'displayName': name,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'isActive': true,
      'profileImageUrl': null,
      'phoneNumber': null,
      'dateOfBirth': null,
      'gender': null,
      'addresses': [],
      'preferences': {
        'notifications': true,
        'emailUpdates': true,
        'darkMode': false,
      },
    };

    try {
      await _firestore.collection(usersCollection).doc(uid).set(userData);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get user document from Firestore
  static Future<Map<String, dynamic>?> getUserDocument(String uid) async {
    try {
      final doc = await _firestore.collection(usersCollection).doc(uid).get();
      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  //Update User Document
  static Future<bool> updateUserDocument({
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    try {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await _firestore.collection(usersCollection).doc(uid).update(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  //update user porfile
  static Future<bool> updateUserProfile({
    required String uid,
    String? name,
    String? profileImageUrl,
    String? phoneNumber,
    String? gender,
    String? dateOfBirth,
  }) async {
    try {
      final Map<String, dynamic> updateData = {
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (name != null) {
        updateData['name'] = name;
        updateData['displayName'] = name;
      }

      if (phoneNumber != null) updateData['phoneNumber'] = phoneNumber;
      if (dateOfBirth != null) updateData['dateOfBirth'] = dateOfBirth;
      if (gender != null) updateData['gender'] = gender;
      if (profileImageUrl != null) {
        updateData['profileImageUrl'] = profileImageUrl;
      }

      await _firestore.collection(usersCollection).doc(uid).update(updateData);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Add user address
  static Future<bool> addUserAddress({
    required String uid,
    required Map<String, dynamic> address,
  }) async {
    try {
      await _firestore.collection(usersCollection).doc(uid).update({
        'addresses': FieldValue.arrayUnion([address]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  //Update user preferences
  static Future<bool> updateUserPreferences({
    required String uid,
    required Map<String, dynamic> preferences,
  }) async {
    try {
      await _firestore.collection(usersCollection).doc(uid).update({
        'preferences': preferences,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  //Delete user document (for account deletion)
  static Future<bool> deleteUserDocument(String uid) async {
    try {
      await _firestore.collection(usersCollection).doc(uid).delete();

      return true;
    } catch (e) {
      return false;
    }
  }

  // check if user document exists
  static Future<bool> userDocumentExists(String uid) async {
    try {
      final doc = await _firestore.collection(usersCollection).doc(uid).get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }

  //get user stream for real-time updates
  static Stream<DocumentSnapshot<Map<String, dynamic>>> getUserStream(
    String uid,
  ) {
    return _firestore.collection(usersCollection).doc(uid).snapshots();
  }
}
