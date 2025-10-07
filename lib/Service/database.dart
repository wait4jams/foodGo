import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class DataBaseMethods{
  Future addUserDetails(Map<String,dynamic>userInfoMap,String id)async{
    return FirebaseFirestore.instance.collection("users").doc(id).set(userInfoMap);
  }
  Future addUserOrderDetails(Map<String,dynamic>userOrderMap,String id,String orderId)async{
    return FirebaseFirestore.instance.collection("users").doc(id).collection("order").doc(orderId)
        .set(userOrderMap);
  }
  Future addAdminOrderDetails(Map<String,dynamic>userOrderMap,String orderId)async{
    return FirebaseFirestore.instance.collection("order").doc(orderId)
        .set(userOrderMap);
  }
  Future<Stream<QuerySnapshot>> getUserOrder(String id) async {
     return await FirebaseFirestore.instance.collection('users').doc(id).collection("orders").snapshots();

  }
// Future<QuerySnapshot>getUserWalletByEmail(String email)async{
//     return FirebaseFirestore.instance.collection("users").where("Email",isEqualTo: email).get();
// }
// // Future updateUserWallet(String amount,String id)async{
// //     return await FirebaseFirestore.instance.collection('users').doc(id).update({"Wallet":amount});
// // }
//   Future<void> updateUserWallet(String amount, String id) async {
//     try {
//       await FirebaseFirestore.instance
//           .collection("users")
//           .doc(id)
//           .set({
//         "Wallet": amount,
//       }, SetOptions(merge: true)); // This will create or update the doc
//     } catch (e) {
//       print("Error updating wallet: $e");
//     }
//   }

  Future<QuerySnapshot> getUserWalletByEmail(String email) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .where("Email", isEqualTo: email)
        .get();
  }

  Future<void> updateUserWallet(String amount, String id) async {
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(id)
          .update({"Wallet": amount});
    } catch (e) {
      print("Error updating wallet: $e");
      throw e;
    }
  }
  Future<Stream<QuerySnapshot>> getAdminOrder() async {
    return await FirebaseFirestore.instance.collection('Orders').where("Status",isEqualTo: "pending").snapshots();

  }
  Future<void> updateAdminOrder( String id) async {
      await FirebaseFirestore.instance
          .collection("orders")
          .doc(id)
          .update({"Status": "Delivered"});
  }
  Future<void> updateUserOrder( String userid,String docid) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(userid).collection("orders").doc(docid)
        .update({"Status": "Delivered"});
  }
  Future<Stream<QuerySnapshot>> getAllUsers() async {
    return await FirebaseFirestore.instance.collection('users')
        .snapshots();

  }
  Future<void> deleteUser( String id) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .delete();
  }

  Future addUserTransaction(Map<String,dynamic>userOrderMap,String id)async{
    return FirebaseFirestore.instance
        .collection("users")
        .doc(id).collection("Transaction")
        .add(userOrderMap);
  }
  Future<Stream<QuerySnapshot>> getUserTransaction(String id) async {
    return await FirebaseFirestore.instance
        .collection('users').doc(id).collection("Transaction")
        .snapshots();

  }
}
