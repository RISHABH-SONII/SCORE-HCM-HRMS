class Person {
  final String name;
  final List<int> faceJpg;
  final List<int> templates;

  Person({required this.name, required this.faceJpg, required this.templates});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'faceJpg': faceJpg,
      'templates': templates
    };
  }

  static Person fromMap(Map<String, dynamic> map) {
    return Person(
        name: map['name'],
        faceJpg: List<int>.from(map['faceJpg']),
        templates: List<int>.from(map['templates'])
    );
  }

  // Add this for better debug printing
  @override
  String toString() {
    return '''
      Person {
        name: "$name",
        faceJpg: ${faceJpg.length} bytes,
        templates: ${templates.length} bytes,
        facePreview: ${faceJpg.take(5).join(',')}...,
        templatesPreview: ${templates.take(5).join(',')}...
      }''';
  }

  // Optional: Add a method to print full details
  void printDetails() {
    print('╔══════════════════════════════════════╗');
    print('║            PERSON DETAILS            ║');
    print('╠══════════════════════════════════════╣');
    print('║ Name: $name');
    print('║ Face JPG size: ${faceJpg.length} bytes');
    print('║ Templates size: ${templates.length} bytes');
    print('║ First 5 face bytes: ${faceJpg.take(5).join(', ')}');
    print('║ First 5 template bytes: ${templates.take(5).join(', ')}');
    print('╚══════════════════════════════════════╝');
  }
}