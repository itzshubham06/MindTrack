import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:mindtrack/loginscreen.dart';

class UserProfile extends StatefulWidget {
  @override
  _UserProfileState createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  late Future<Map<String, dynamic>?> _userProfile;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _dobController = TextEditingController();
  String? _profileImageUrl;
  File? _image;

  @override
  void initState() {
    super.initState();
    _userProfile = fetchUserProfile();
  }

  // Fetch user profile from Firestore
  Future<Map<String, dynamic>?> fetchUserProfile() async {
    try {
      String? userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId != null) {
        final DocumentSnapshot<Map<String, dynamic>> snapshot =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

        if (snapshot.exists) {
          Map<String, dynamic> userMap = snapshot.data()!;

          _nameController.text = userMap['username'] ?? '';
          _emailController.text = userMap['email'] ?? '';
          _phoneController.text = userMap['mobile_no'] ?? '';
         _profileImageUrl = userMap['photoURL'];

          return userMap;
        } else {
          print('User data not found!');
          return null;
        }
      } else {
        print('User not logged in!');
        return null;
      }
    } catch (e) {
      print('Error fetching user profile: $e');
      return null;
    }
  }

  // Pick an image from the gallery
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Save changes to Firestore
  Future<void> _saveChanges() async {
    String? userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId != null) {
      try {
        final DocumentReference ref =
        FirebaseFirestore.instance.collection('users').doc(userId);
        await ref.update({
          'username': _nameController.text,
          'mobile_no': _phoneController.text,
          'dob': _dobController.text,
          'profileImageUrl': _profileImageUrl,
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Profile updated successfully!')));
      } catch (e) {
        print('Error updating profile: $e');
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to update profile!')));
      }
    }
  }

  // Logout Function
  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen()));
    } catch (e) {
      print('Error logging out: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile'),
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _userProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('An error occurred: ${snapshot.error}'),
            );
          } else if (!snapshot.hasData || snapshot.data == null) {
            return Center(
              child: Text('User profile not found.'),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Picture

                Center(
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: _image == null
                              ? (_profileImageUrl != null
                              ? NetworkImage(_profileImageUrl!)
                              : null) // Set to null to allow the icon to be visible
                              : FileImage(_image!) as ImageProvider,

                          // Person icon when no image is available
                          child: _image == null && _profileImageUrl == null
                              ? Icon(
                            Icons.person,
                            size: 50, // Adjust size as needed
                            color: Colors.white70,
                          )
                              : null, // No icon when an image is set
                          backgroundColor: Colors.grey[300],
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.blue, // Background color of the icon
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20, // Adjust icon size
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Name Field
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 10),

                // Email Field
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: Icon(Icons.email),
                    suffixIcon: Icon(Icons.check_circle, color: Colors.green),
                  ),
                  enabled: false,
                ),
                SizedBox(height: 10),

                // Phone Field
                TextField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),
                SizedBox(height: 10),

                // Date of Birth Field
                TextField(
                  controller: _dobController,
                  decoration: InputDecoration(
                    labelText: 'Date of Birth',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                ),
                SizedBox(height: 20),

                // Save Changes Button
                ElevatedButton(
                  onPressed: _saveChanges,
                  child: Text('Save Changes'),
                ),

                SizedBox(height: 20),

                // Logout Button
                Center(
                  child: ElevatedButton(
                    onPressed: _logout,
                    child: Text('Log Out'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
