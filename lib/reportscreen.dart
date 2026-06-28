import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ReportScreen extends StatefulWidget {
  _ReportScreenState createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {

  CollectionReference ref=FirebaseFirestore.instance.collection('users');
  FirebaseAuth _auth=FirebaseAuth.instance;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mental Health Report"),
        backgroundColor: Colors.blueAccent,
      ),
      body: StreamBuilder(
        stream: ref.doc(_auth.currentUser!.uid).collection('Reports').snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot){
          if(streamSnapshot.connectionState==ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          } else if(streamSnapshot.hasError){
            return Center(child: Text("Something went wrong"),);
          } else if(!streamSnapshot.hasData || streamSnapshot.data!.docs.isEmpty){
            return Center(child: Text("No any data"),);
          } else {
            return ListView.builder(
              itemCount: streamSnapshot.data!.docs.length,
              itemBuilder: (itemBuilder,index){
                DocumentSnapshot data=streamSnapshot.data!.docs[index];
                return data['des']!=null ?Padding(
                  padding: EdgeInsets.all(10),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.grey.withOpacity(0.2),borderRadius: BorderRadius.circular(5)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Score: ${data['totalScore']}',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Mental State: ${data['mentalState']}',
                            style: TextStyle(fontSize: 18),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Report:',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          Text(
                            data['des'],
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              // Share or save the report
                            },
                            child: Text('Share Report'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ):SizedBox();
              },
            );
          }
        },
      )
    );
  }
}
