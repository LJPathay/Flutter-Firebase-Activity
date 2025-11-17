import 'package:cloud_firestore/cloud_firestore.dart';

class Employee {
  final String id;
  final String email;
  final String name;
  final String password;

  Employee({
    required this.id,
    required this.email,
    required this.name,
    required this.password,
  });

  // Create Employee from Firestore document
  factory Employee.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Employee(
      id: documentId,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      password: data['password'] ?? '',
    );
  }

  // Convert Employee to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
    };
  }

  @override
  String toString() {
    return 'Employee(name: $name, email: $email)';
  }
}