class PracticeHomeModel {
  final String name;
  final String icon;
  final String link;
  final String title;

  PracticeHomeModel(
      {required this.name,
      required this.icon,
      required this.link,
      required this.title});

  factory PracticeHomeModel.fromJson(Map<String, dynamic> json) {
    return PracticeHomeModel(
      name: json['name'] as String,
      icon: json['icon'] as String,
      link: json['link'] as String,
      title: json['title'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'icon': icon,
      'link': link,
      'title': title,
    };
  }
  
}
