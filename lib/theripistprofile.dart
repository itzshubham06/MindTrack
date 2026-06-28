import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mindtrack/theripistdetails.dart';


class Theripistprofile extends StatefulWidget {
  @override
  _TheripistprofileState createState() => _TheripistprofileState();
}

class _TheripistprofileState extends State<Theripistprofile> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Uploads therapists' data to Firestore (Run only once)
  Future<void> uploadTherapistsToFirestore() async {
    // final List<Map<String, String>> therapists = [
    //
    //   {"name": "Dr. Akash Pude",
    //     "education": "Counseling Psychologist",
    //     "specialty": "General Counseling",
    //     "hospital": "Samvaad Mental Health",
    //     "location": "Maharashtra", "phone":
    //   "+91 87882 15225"
    //   },
    //
    //   {"name": "Dr. Pramod Sagar",
    //     "education": "Clinical Psychologist",
    //     "specialty": "Clinical Psychology",
    //     "hospital": "Harmony Psychiatry Hospital",
    //     "location": "Mumbai",
    //     "phone": "+91 98234 56789"
    //   },
    //
    //   {"name": "Dr.Harshad Sagar",
    //     "education": "PhD in Psychology",
    //     "specialty": "Anxiety & Depression",
    //     "hospital": "Mind Wellness Clinic",
    //     "location": "Mumbai",
    //     "phone": "+91 98765 43210"
    //   },
    //
    //   {"name": "Dr. Manoj Mali",
    //     "education": "MPhil in Clinical Psychology",
    //     "specialty": "Bipolar & Schizophrenia",
    //     "hospital": "GrowR Hospital",
    //     "location": "Pune",
    //     "phone": "+91 98234 56789"},
    //
    //   {"name": "Dr. Shubham Kale",
    //     "education": "Clinical Psychologist",
    //     "specialty": "Child & Adolescent Therapy",
    //     "hospital": "Emory University Hospital",
    //     "location": "Mumbai",
    //     "phone": "+91 97654 32109"
    //   },
    // ];

    // for (var therapist in therapists) {
    //   await _firestore.collection('therapists').add(therapist);
    // }
    // print("Therapist details uploaded successfully.");
  }

  @override
  void initState() {
    super.initState();
    uploadTherapistsToFirestore();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D1321),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Color(0xff07f3de),
        title: Text(
          "Therapist Profile",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Color(0xff000000)),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xff212435), size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection('therapists').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No therapists available", style: TextStyle(color: Colors.white)));
          }

          final therapists = snapshot.data!.docs;

          return ListView.builder(
            itemCount: therapists.length,
            itemBuilder: (context, index) {
              final therapist = therapists[index].data() as Map<String, dynamic>;

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TherapistDetails(
                        name: therapist["name"] ?? "N/A",
                        phone: therapist["phone"] ?? "N/A",
                        hospitalName: therapist["hospital"] ?? "N/A",
                        specialty: therapist["specialty"] ?? "N/A",
                        location: therapist["location"] ?? "N/A",
                      ),
                    ),
                  );
                },
                child: Card(
                  color: Colors.white10,
                  margin: EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(therapist["name"] ?? "N/A", style: TextStyle(color: Colors.white)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Specialty: ${therapist["specialty"] ?? "N/A"}", style: TextStyle(color: Colors.white70)),
                        Text("Hospital: ${therapist["hospital"] ?? "N/A"}", style: TextStyle(color: Colors.white70)),
                        Text("Location: ${therapist["location"] ?? "N/A"}", style: TextStyle(color: Colors.white70)),
                        Text("Phone: ${therapist["phone"] ?? "N/A"}", style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    leading: Icon(Icons.person, color: Colors.white),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
