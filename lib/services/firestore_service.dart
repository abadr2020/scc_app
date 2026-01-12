import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/membership_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<Membership?> getMembership(String membershipId) async {
    try {
      // 1. Fetch Main Membership Document
      DocumentSnapshot doc = await _db
          .collection('main_membership')
          .doc(membershipId)
          .get();

      if (!doc.exists) {
        return null;
      }

      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      Membership membership = Membership.fromMap(data, doc.id);

      // 2. Fetch Wives Subcollection
      QuerySnapshot wivesSnapshot = await _db
          .collection('main_membership')
          .doc(membershipId)
          .collection('wives')
          .get();

      membership.wives = wivesSnapshot.docs
          .map((doc) => Wife.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      // 3. Fetch Children Subcollection
      QuerySnapshot childrenSnapshot = await _db
          .collection('main_membership')
          .doc(membershipId)
          .collection('children')
          .get();

      membership.children = childrenSnapshot.docs
          .map((doc) => Child.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      return membership;
    } catch (e) {
      print('Error fetching membership: $e');
      rethrow;
    }
  }
}
