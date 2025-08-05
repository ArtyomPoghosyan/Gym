class BodyParts {
  late String image;
  late String title;

  BodyParts({required this.image, required this.title});

  factory BodyParts.fromMap(Map<String, dynamic> body) {
    return BodyParts(image: body['image'], title: body['title']);
  }

  @override
  String toString() {
    return 'BodyParts(image:$image,title:$title)';
  }
}
