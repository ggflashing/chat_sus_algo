

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userListProvider = StreamProvider<List<Map<String, dynamic>>>((red){
  return FirebaseFirestore.instance
      .collection("Users")
      .snapshots()
      .map((snapshot){
        return snapshot.docs.map((doc) => doc.data()).toList();
  });


});