import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

class FirebaseStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadFile(File file, String filePath) async {
    try {
      final ref = _storage.ref().child(filePath);
      final uploadTask = await ref.putFile(file);
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }

  Future<String> uploadFileFromData(
    Uint8List data,
    String filePath,
    String contentType,
  ) async {
    try {
      final ref = _storage.ref().child(filePath);
      final metadata = SettableMetadata(contentType: contentType);
      final uploadTask = await ref.putData(data, metadata);
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload file data: $e');
    }
  }

  Future<String> uploadImage(File imageFile, {String? customName}) async {
    try {
      final fileName = customName ?? path.basename(imageFile.path);
      final filePath = 'images/$fileName';
      return await uploadFile(imageFile, filePath);
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<String> uploadVideo(File videoFile, {String? customName}) async {
    try {
      final fileName = customName ?? path.basename(videoFile.path);
      final filePath = 'videos/$fileName';
      return await uploadFile(videoFile, filePath);
    } catch (e) {
      throw Exception('Failed to upload video: $e');
    }
  }

  Future<void> deleteFile(String filePath) async {
    try {
      final ref = _storage.ref().child(filePath);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete file: $e');
    }
  }

  Future<String> getDownloadURL(String filePath) async {
    try {
      final ref = _storage.ref().child(filePath);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to get download URL: $e');
    }
  }

  Future<ListResult> listFiles(String directoryPath) async {
    try {
      final ref = _storage.ref().child(directoryPath);
      return await ref.listAll();
    } catch (e) {
      throw Exception('Failed to list files: $e');
    }
  }

  Future<FullMetadata> getMetadata(String filePath) async {
    try {
      final ref = _storage.ref().child(filePath);
      return await ref.getMetadata();
    } catch (e) {
      throw Exception('Failed to get metadata: $e');
    }
  }

  Stream<TaskSnapshot> uploadFileStream(File file, String filePath) {
    final ref = _storage.ref().child(filePath);
    return ref.putFile(file).snapshotEvents;
  }

  Stream<TaskSnapshot> uploadDataStream(
    Uint8List data,
    String filePath,
    String contentType,
  ) {
    final ref = _storage.ref().child(filePath);
    final metadata = SettableMetadata(contentType: contentType);
    return ref.putData(data, metadata).snapshotEvents;
  }

  Future<double> getFileSize(String filePath) async {
    try {
      final metadata = await getMetadata(filePath);
      return metadata.size?.toDouble() ?? 0.0;
    } catch (e) {
      throw Exception('Failed to get file size: $e');
    }
  }

  Future<DateTime?> getCreationTime(String filePath) async {
    try {
      final metadata = await getMetadata(filePath);
      return metadata.timeCreated;
    } catch (e) {
      throw Exception('Failed to get creation time: $e');
    }
  }
}
