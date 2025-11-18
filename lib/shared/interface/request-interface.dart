import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class RequestModel {
  String userName;
  String userPhone;
  String deviceID;
  Timestamp requestTime;
  String query;
  bool status;

  RequestModel(
      {required this.userName,
      required this.userPhone,
      required this.deviceID,
      required this.requestTime,
      required this.query,
      required this.status});
  Map<String, dynamic> toMap() {
    return {
      'name': userName,
      'phone': userPhone,
      'new_device_id': deviceID,
      'request_time': requestTime,
      'query': query,
      'status': status
    };
  }

  factory RequestModel.fromfirestore(DocumentSnapshot user) {
    dynamic map = user.data();
    return RequestModel(
        userName: map['name'],
        userPhone: map['phone'],
        deviceID: map['new_device_id'],
        requestTime: map['request_time'],
        query: map['query'],
        status: map['status']);
  }

  String toJson() => json.encode(toMap());
  factory RequestModel.fromJson(String sourse) =>
      RequestModel.fromfirestore(json.decode(sourse));
}
