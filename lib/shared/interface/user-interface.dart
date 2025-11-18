import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String userPhone;
  String userName;
  String deviceID;
  String webPass;
  bool isAdmin;
  bool isActive;
  Timestamp lastUsed;
  Timestamp signUp;
  int photoTaken;
  int photoEdited;
  int takenSave;
  int editedSave;

  UserModel({
    required this.userName,
    required this.userPhone,
    required this.deviceID,
    required this.webPass,
    required this.isAdmin,
    required this.isActive,
    required this.lastUsed,
    required this.signUp,
    required this.photoTaken,
    required this.photoEdited,
    required this.takenSave,
    required this.editedSave,
  });
  Map<String, dynamic> toMap() {
    return {
      'name': userName,
      'phone': userPhone,
      'device_id': deviceID,
      'web_pass': webPass,
      'is_admin': isAdmin,
      'is_active': isActive,
      'last_used': lastUsed,
      "sign_up": signUp,
      "image_taken": photoTaken,
      "image_edited": photoEdited,
      "image_taken_save": takenSave,
      "image_edited_save": editedSave
    };
  }

  factory UserModel.fromfirestore(DocumentSnapshot user) {
    dynamic map = user.data();
    return UserModel(
        userName: map['name'],
        userPhone: map['phone'],
        deviceID: map['device_id'],
        webPass: map['web_pass'],
        isAdmin: map['is_admin'],
        isActive: map['is_active'],
        lastUsed: map['last_used'],
        signUp: map['sign_up'],
        photoTaken: map["image_taken"],
        photoEdited: map["image_edited"],
        takenSave: map["image_taken_save"],
        editedSave: map["image_edited_save"]);
  }

  String toJson() => json.encode(toMap());
  factory UserModel.fromJson(String sourse) =>
      UserModel.fromfirestore(json.decode(sourse));
}