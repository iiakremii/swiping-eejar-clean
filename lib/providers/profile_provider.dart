import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  String name = "akrem";
  String about = "";
  String photo = 'assets/images/profile1.jpg';
  DateTime? dateOfBirth;
  String? idDocType;
  String? uploadedFileName;
  double uploadProgress = 0.5;
  double uploadedFileSizeMB = 5.6;

  void setName(String value) {
    name = value;
    notifyListeners();
  }

  void setAbout(String value) {
    about = value;
    notifyListeners();
  }

  void setDateOfBirth(DateTime value) {
    dateOfBirth = value;
    notifyListeners();
  }

  void setIdDocType(String value) {
    idDocType = value;
    notifyListeners();
  }

  void setUploadedFile(String fileName, double fileSizeMB) {
    uploadedFileName = fileName;
    uploadedFileSizeMB = fileSizeMB;
    uploadProgress = 0.0;
    notifyListeners();
  }

  void setUploadProgress(double progress) {
    uploadProgress = progress;
    notifyListeners();
  }

  void setPhoto(String value) {
    photo = value;
    notifyListeners();
  }

  // Dynamic completion calculation based on all fields
  double get completion {
    int total = 6; // name, about, photo, dateOfBirth, idDocType, uploadedFileName
    int filled = 0;
    if (name.isNotEmpty) filled++;
    if (about.isNotEmpty) filled++;
    if (photo.isNotEmpty) filled++;
    if (dateOfBirth != null) filled++;
    if (idDocType != null) filled++;
    if (uploadedFileName != null && uploadedFileName!.isNotEmpty) filled++;
    return filled / total;
  }

  // Validation: all fields must be filled
  bool get isValid {
    return name.isNotEmpty && about.isNotEmpty && photo.isNotEmpty && dateOfBirth != null && idDocType != null && uploadedFileName != null && uploadedFileName!.isNotEmpty;
  }
} 