// ignore_for_file: public_member_api_docs, sort_constructors_first
class BookModel {
  final String title;
  final String image;
  final String authors;
  final String publisher;

  BookModel({
    required this.title,
    required this.image,
    required this.authors,
    required this.publisher,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};

    return BookModel(
      title: volumeInfo['title'] ?? 'No title',
      image: (volumeInfo['imageLinks'] != null)
          ? volumeInfo['imageLinks']['thumbnail']
          : 'https://via.placeholder.com/150',
      authors: (volumeInfo['authors'] != null)
          ? (volumeInfo['authors'] as List).join(',')
          : 'Unkown authors',
      publisher: volumeInfo['publisher'] ?? 'Unkown publisher',
    );
  }
}
