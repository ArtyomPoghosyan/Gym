class CardModel {
  late int id;
  late String title;
  late String description;

  CardModel({required this.id, required this.title, required this.description});

  factory CardModel.fromMap(Map<String, dynamic> card) {
    return CardModel(
        id: card['id'], title: card['title'], description: card['description']);
  }
  String printCard(){
    return 'CardModel(id: $id, title: $title, description: $description)';
  }
}


