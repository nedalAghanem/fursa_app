class FaqModel {
  final int id;
  final String question;
  final String answer;
  final String category;
  final int order;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  FaqModel({
    required this.id,
    required this.question,
    required this.answer,
    this.category = '',
    this.order = 0,
    this.isActive = true,
    this.createdAt = '',
    this.updatedAt = '',
  });

  factory FaqModel.fromJson(Map<String, dynamic> json) {
    return FaqModel(
      id: json['id'] ?? 0,
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
      category: json['category'] ?? '',
      order: json['order'] ?? 0,
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'answer': answer,
      'category': category,
      'order': order,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  FaqModel copyWith({
    int? id,
    String? question,
    String? answer,
    String? category,
    int? order,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) {
    return FaqModel(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      category: category ?? this.category,
      order: order ?? this.order,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PolicyModel {
  final int id;
  final String title;
  final String content;
  final String type;
  final String version;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  PolicyModel({
    required this.id,
    required this.title,
    required this.content,
    this.type = '',
    this.version = '1.0',
    this.isActive = true,
    this.createdAt = '',
    this.updatedAt = '',
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    return PolicyModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      type: json['type'] ?? '',
      version: json['version'] ?? '1.0',
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'type': type,
      'version': version,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  PolicyModel copyWith({
    int? id,
    String? title,
    String? content,
    String? type,
    String? version,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) {
    return PolicyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      version: version ?? this.version,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}