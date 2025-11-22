class Pairing {
  final String title;
  final List<String> components;
  final String explanation;

  Pairing({
    required this.title,
    required this.components,
    required this.explanation,
  });

  factory Pairing.fromJson(Map<String, dynamic> json) {
    final comps = (json['components'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        <String>[];
    return Pairing(
      title: json['title']?.toString() ?? '',
      components: comps,
      explanation: json['explanation']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'components': components,
      'explanation': explanation,
    };
  }
}