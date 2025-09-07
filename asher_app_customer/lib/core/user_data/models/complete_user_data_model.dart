class CompleteUserDataModel {
  final String email;
  final String name;
  final String governmentId;
  final String nationality;
  // final dynamic photo; // For file upload, use appropriate type if needed

  CompleteUserDataModel({
   required this.email,
   required this.name,
   required this.governmentId,
   required this.nationality,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'governmentId': governmentId,
      'nationality': nationality,
      // 'photo': photo, // Handle file upload separately if needed
    };
  }
}