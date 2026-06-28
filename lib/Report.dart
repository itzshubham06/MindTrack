import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Report {
  CollectionReference ref=FirebaseFirestore.instance.collection('users');
  FirebaseAuth _auth=FirebaseAuth.instance;
  void count(String res){
    switch (res) {
      case "Yes":
        updateScore("2");
        break;
      case "Sometimes":
        updateScore("1");
        break;
      case "Very low":
        updateScore("0");
        break;
      case "Moderate":
        updateScore("1");
        break;
      case "High":
        updateScore("2");
        break;
      case "No":
        updateScore("0");
        break;
      default:
        break;
    }
  }
  void updateScore(String score)async {
    CollectionReference reference=ref.doc(_auth.currentUser!.uid).collection('Reports');
    DocumentSnapshot data=await FirebaseFirestore.instance.collection('users').doc(_auth.currentUser!.uid).get();
    DocumentSnapshot past=await reference.doc('chat_${data['chatCount']}').get();
    String pastScore=past['totalScore'];
    await reference.doc('chat_${data['chatCount']}').update({
      'totalScore':(int.parse(pastScore)+int.parse(score)).toString()
    });
  }
}