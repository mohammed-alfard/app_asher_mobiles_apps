class PageViewPhotosModel {
  String imageText;
  String imageUrl;

  PageViewPhotosModel({required this.imageText, required this.imageUrl});

  factory PageViewPhotosModel.fromJson(Map<String, dynamic> json) {
    return PageViewPhotosModel(
      imageText: json['imageText'], 
      imageUrl: json['imageUrl'],
    );
  }
   Map<String, dynamic> toJson() {
    return {
      'imageText': imageText,
      'imageUrl': imageUrl,
    };
  }
}
