import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UploadReport {
  CollectionReference ref=FirebaseFirestore.instance.collection('users');
  FirebaseAuth _auth=FirebaseAuth.instance;
  Future<void> upload() async {
    DocumentSnapshot userData=await ref.doc(_auth.currentUser!.uid).get();
    String chatCount=userData['chatCount'].toString();
    CollectionReference update=ref.doc(_auth.currentUser!.uid).collection('Reports');
    DocumentSnapshot documentSnapshot=await update.doc('chat_${chatCount}').get();
    if (int.parse(documentSnapshot['totalScore'])<= 25) {
      await update.doc('chat_${chatCount}').update({
        'totalScore':documentSnapshot['totalScore'].toString(),
        'mentalState':"Low (Poor mental state)",
        'des':"You may be experiencing symptoms of poor mental health. It's recommended that you seek professional guidance.",
      });
    } else if (int.parse(documentSnapshot['totalScore'])<= 50) {
      await update.doc('chat_${chatCount}').update({
        'totalScore':documentSnapshot['totalScore'].toString(),
        'mentalState':"Moderate (Neutral state)",
        'des':"You may be experiencing moderate symptoms. Consider talking to someone close to you or seeking professional advice."
      });
    } else {
      await update.doc('chat_${chatCount}').update({
        'totalScore':documentSnapshot['totalScore'].toString(),
        'mentalState':"High (Positive mental state)",
        'des': "Your mental health seems to be in a good state. Keep taking care of yourself!",
      });
    }
    await ref.doc(_auth.currentUser!.uid).update({
      'chatCount':(int.parse(chatCount)+1).toString()
    }).then((onValue){
      update.doc('chat_${int.parse(chatCount)+1}').set({
        'totalScore':"0",
        'mentalState':null,
        'des':null,
      });
    });
  }
}