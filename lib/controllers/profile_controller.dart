import 'package:youmeya/consent/consent.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';

class ProfileController extends GetxController {
  var profileImPath = ''.obs;
  var profileImageLink = '';
  var isLoading = false.obs;

  ///textField

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var oldPassController = TextEditingController();
  var newPassController = TextEditingController();
  var phoneNumberController = TextEditingController();

  /// Bytes of the picked image, so the same code path works on web.
  var profileImBytes = Uint8List(0).obs;

  Future<Uint8List> pickedImageBytes() async {
    if (profileImBytes.value.isNotEmpty) return profileImBytes.value;
    throw Exception("No image selected.");
  }

  changeImage(context) async {
    try {
      final img = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 70);
      if (img == null) return;
      profileImPath.value = img.path;
      profileImBytes.value = await img.readAsBytes();
    } on PlatformException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
  }

  ///upload profile image

  Future<void> uploadProfileImage() async {
    try {
      if (currentUser == null) {
        throw Exception("Current user is null. Cannot upload profile image.");
      }

      if (profileImPath.value.isEmpty) {
        throw Exception("Profile image path is empty. Cannot upload profile image.");
      }

      var fileName = basename(profileImPath.value);
      var destination = 'images/${currentUser!.uid}/$fileName';
      Reference ref = FirebaseStorage.instance.ref().child(destination);

      // putData works on mobile and web alike, unlike putFile which needs dart:io.
      final bytes = await pickedImageBytes();
      TaskSnapshot uploadTask = await ref.putData(
        bytes,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      if (uploadTask.state == TaskState.success) {
        profileImageLink = await ref.getDownloadURL();
        print("Profile image uploaded successfully. Download URL: $profileImageLink");
      } else {
        throw Exception("Failed to upload profile image.");
      }
    } catch (e) {
      print("Error uploading profile image: $e");
    }
  }





  // uploadProfileImage() async {
  //   var fileName = basename(profileImPath.value);
  //   var destination = 'images/${currentUser!.uid}/$fileName';
  //   Reference ref = FirebaseStorage.instance.ref().child(destination);
  //   await ref.putFile(File(profileImPath.value));
  //   profileImageLink = await ref.getDownloadURL();
  // }

  updateProfileImage({imgUrl}) async {
    var store = fireStore.collection('users').doc(currentUser!.uid);
    await store.set({
      'imageUrl': imgUrl,
    }, SetOptions(merge: true));
    isLoading(false);
  }

  updateProfile({phoneNumber}) async {
    var store = fireStore.collection('users').doc(currentUser!.uid);
    await store.set({
      'phone_number': phoneNumber,
    }, SetOptions(merge: true));
    isLoading(false);
  }

  /// Changes the password through Firebase Auth. The Firestore document never
  /// holds a password.
  Future<String?> updateProfilePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.email == null) return 'not-signed-in';
    try {
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(cred);
      await user.updatePassword(newPassword);
      isLoading(false);
      return null;
    } on FirebaseAuthException catch (e) {
      isLoading(false);
      // The screen turns this code into a message in the chosen language.
      return e.code;
    }
  }


  updateProfileName({name}) async {
    var store = fireStore.collection('users').doc(currentUser!.uid);
    await store.set({
      'name': name,
    }, SetOptions(merge: true));
    isLoading(false);
  }


  updateProfileEmail({email}) async {
    var store = fireStore.collection('users').doc(currentUser!.uid);
    await store.set({
      'email': email,
    }, SetOptions(merge: true));
    isLoading(false);
  }




  changeAuthPassword({email, password, newPassword}) async {
    final cred = EmailAuthProvider.credential(email: email, password: password);

    await currentUser!.reauthenticateWithCredential(cred).then((value) {
      currentUser!.updatePassword(newPassword);
    }).catchError((error) {
      print(error.toString());
    });
  }
}