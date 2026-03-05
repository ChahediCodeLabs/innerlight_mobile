import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';
class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<UserProfile> getUserStream(String uid) {
    print('DEBUG: [FirestoreService] Opening stream for users/$uid');
    return _firestore.collection('users').doc(uid).snapshots().map(
      (snapshot) {
        if (!snapshot.exists || snapshot.data() == null) {
          print('DEBUG: [FirestoreService] Profile NOT FOUND for $uid. Sending not-found error.');
          throw FirebaseException(
            plugin: 'cloud_firestore',
            code: 'not-found',
            message: 'Profile creation in progress...',
          );
        }
        print('DEBUG: [FirestoreService] Profile FOUND for $uid. Data keys: ${snapshot.data()?.keys}');
        return UserProfile.fromMap(snapshot.data()!);
      },
    );
  }

  Future<String> saveDailySessionWithResults(
    String uid,
    String type,
    double score,
    Map<String, dynamic> testResults,
  ) async {
    try {
      final userRef = _firestore.collection('users').doc(uid);
      final historyRef = userRef.collection('history');

      // 1. Fetch current user data for context
      final userDoc = await userRef.get();
      final userData = userDoc.data() ?? {};
      
      // 2. Create session document with full results (No AI analysis)
      final sessionData = {
        'type': type,
        'score': score,
        'testResults': testResults,
        'timestamp': DateTime.now().toIso8601String(),
        'createdAt': FieldValue.serverTimestamp(),
        // Keep placeholders to maintain Firestore schema consistency if needed, 
        // or just remove them if not used by any UI anymore.
        'ai_analysis': 'Analysis pending localized updates...',
        'ai_advice': '',
        'ai_notification': {},
        'ai_motivation': '',
        'ai_tomorrow_qcm': [],
        'ai_tomorrow_game_rounds': [],
        'analyzed_at': FieldValue.serverTimestamp(),
      };
      
      print('  → Saving session to users/$uid/history');
      final docRef = await historyRef.add(sessionData);
      print('  ✓ Session document created: ${docRef.id}');

      // 3. Update user profile cumulative data
      Map<String, dynamic> updates = {
        'lastActiveDate': DateTime.now().toIso8601String(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (type == 'personality') {
        updates['lastPersonalityTestDate'] = FieldValue.serverTimestamp();
        updates['latestMbtResult'] = (testResults['mbti'] ?? {})['type'];
        
        // Cumulative weights update
        Map<String, double> oldWeights = Map<String, double>.from(userData['personalityWeights'] ?? {});
        Map<String, double> newWeights = Map<String, double>.from(testResults['rawWeights'] ?? {});
        newWeights.forEach((key, value) {
          oldWeights[key] = (oldWeights[key] ?? 0.0) + value;
        });
        updates['personalityWeights'] = oldWeights;
      } else {
        updates['lastIntelligenceTestDate'] = FieldValue.serverTimestamp();
        updates['latestIqScore'] = testResults['iqEstimate'];
        updates['intelligenceIndex'] = testResults['intelligenceIndex'];
        updates['concentrationIndex'] = testResults['concentrationIndex'];
      }

      await userRef.update(updates);

      return docRef.id;
    } catch (e) {
      print('  ✗ Error saving session: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getSessionAnalysis(String uid, String sessionId) async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('history')
          .doc(sessionId)
          .get();
      return snapshot.data();
    } catch (e) {
      print('Error fetching session: $e');
      return null;
    }
  }

  Future<void> saveDailySession(String uid, String type, double score) async {
    final userRef = _firestore.collection('users').doc(uid);
    final historyRef = userRef.collection('history');

    final batch = _firestore.batch();

    // Save session to history
    final sessionData = {
      'type': type,
      'score': score,
      'timestamp': DateTime.now().toIso8601String(),
    };
    batch.set(historyRef.doc(), sessionData);

    // Update user profile
    final userDoc = await userRef.get();
    if (!userDoc.exists) {
      throw Exception('User profile not found');
    }

    final userData = userDoc.data()!;
    final currentStreak = (userData['currentStreak'] ?? 0).toInt() + 1;

    // Update indices based on score (mock logic)
    double personalityIndex = (userData['personalityIndex'] ?? 0.0).toDouble();
    double intelligenceIndex = (userData['intelligenceIndex'] ?? 0.0).toDouble();
    double concentrationIndex = (userData['concentrationIndex'] ?? 0.0).toDouble();

    if (type == 'personality') {
      personalityIndex = (personalityIndex + score / 100).clamp(0.0, 100.0);
    } else if (type == 'intelligence') {
      intelligenceIndex = (intelligenceIndex + score / 100).clamp(0.0, 100.0);
    } else if (type == 'concentration') {
      concentrationIndex = (concentrationIndex + score / 100).clamp(0.0, 100.0);
    }

    final updatedData = {
      'lastActiveDate': DateTime.now().toIso8601String(),
      'currentStreak': currentStreak,
      'personalityIndex': personalityIndex,
      'intelligenceIndex': intelligenceIndex,
      'concentrationIndex': concentrationIndex,
    };

    batch.update(userRef, updatedData);

    await batch.commit();
  }

  Future<void> createUserProfile(UserProfile userProfile) async {
    try {
      print('  → Creating Firestore document for user ${userProfile.uid}');
      
      // Create the complete user document with all fields
      final userData = userProfile.toMap();
      
      // Override timestamp fields to use Firestore server timestamps
      userData['createdAt'] = FieldValue.serverTimestamp();
      userData['updatedAt'] = FieldValue.serverTimestamp();
      userData['lastActiveDate'] = FieldValue.serverTimestamp();
      
      // Create main user document
      print('DEBUG: Writing user document to path: users/${userProfile.uid}');
      print('DEBUG: Document Data: $userData');
      
      await _firestore.collection('users').doc(userProfile.uid).set(userData);
      print('DEBUG: Firestore .set() call finished without error');
      
      // Create an initial empty history subcollection marker
      // This ensures the subcollection exists for the cloud function
      print('  → Creating history subcollection marker');
      await _firestore
          .collection('users')
          .doc(userProfile.uid)
          .collection('history')
          .doc('_init')
          .set({
        'initialized': true,
        'createdAt': FieldValue.serverTimestamp(),
      });
      print('  ✓ History subcollection marker created');
      
      // Verify the document was actually created
      print('  → Verifying document creation...');
      final doc = await _firestore.collection('users').doc(userProfile.uid).get();
      if (doc.exists) {
        print('✓ User profile created and verified for ${userProfile.uid}');
      } else {
        print('✗ Document creation failed - document does not exist after write!');
        throw Exception('Firestore document write failed: document not found after creation');
      }
    } catch (e) {
      print('✗ Error creating user profile: $e');
      print('✗ Stack trace: ${StackTrace.current}');
      rethrow;
    }
  }

  Future<void> updateUserProfile(UserProfile userProfile) async {
    try {
      final userData = userProfile.toMap();
      userData['updatedAt'] = FieldValue.serverTimestamp();
      print('→ Updating user profile for ${userProfile.uid}');
      await _firestore.collection('users').doc(userProfile.uid).update(userData);
      print('✓ User profile updated for ${userProfile.uid}');
    } catch (e) {
      print('✗ Error updating user profile: $e');
      rethrow;
    }
  }

  Future<void> updateUserProfileFields(String uid, Map<String, dynamic> fields) async {
    try {
      fields['updatedAt'] = FieldValue.serverTimestamp();
      print('→ Updating user fields for $uid');
      await _firestore.collection('users').doc(uid).update(fields);
      print('✓ User fields updated for $uid');
    } catch (e) {
      print('✗ Error updating user fields: $e');
      rethrow;
    }
  }

  Future<void> saveDailyHabitTracker(String uid, dynamic habitTracker) async {
    try {
      final userRef = _firestore.collection('users').doc(uid);
      final trackersRef = userRef.collection('habit_trackers');
      
      print('  → Saving habit tracker for user $uid');
      final trackerMap = habitTracker.toMap();
      await trackersRef.doc(habitTracker.id).set(trackerMap);
      print('  ✓ Habit tracker saved: ${habitTracker.id}');
    } catch (e) {
      print('  ✗ Error saving habit tracker: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getHabitTrackers(String uid) async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('habit_trackers')
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      print('Error fetching habit trackers: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getLatestSession(String uid, String type) async {
    try {
      // Simplified query to avoid composite index requirement
      // Fetch the last few documents and filter in Dart
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('history')
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get();
      
      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (data['type'] == type) {
          return data;
        }
      }
      return null;
    } catch (e) {
      print('Error fetching latest session: $e');
      return null;
    }
  }
}
