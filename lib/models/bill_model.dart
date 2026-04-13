class Bill {
  final String? id;
  final String userId;
  final String name;
  final double amount;
  final DateTime dueDate;
  final String? imageUrl;
  final bool isPaid;
  final String category;
  final DateTime createdAt;

  Bill({
    this.id,
    required this.userId,
    required this.name,
    required this.amount,
    required this.dueDate,
    this.imageUrl,
    this.isPaid = false,
    this.category = 'Other',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Bill.fromMap(Map<String, dynamic> map) {
    return Bill(
      id: map['id'],
      userId: map['user_id'],
      name: map['name'],
      amount: (map['amount'] as num).toDouble(),
      dueDate: DateTime.parse(map['due_date']),
      imageUrl: map['image_url'],
      isPaid: map['is_paid'] ?? false,
      category: map['category'] ?? 'Other',
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'name': name,
      'amount': amount,
      'due_date': dueDate.toIso8601String(),
      'image_url': imageUrl,
      'is_paid': isPaid,
      'category': category,
      'created_at': createdAt.toIso8601String(),
    };
  }

  Bill copyWith({
    String? id,
    String? userId,
    String? name,
    double? amount,
    DateTime? dueDate,
    String? imageUrl,
    bool? isPaid,
    String? category,
    DateTime? createdAt,
  }) {
    return Bill(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      imageUrl: imageUrl ?? this.imageUrl,
      isPaid: isPaid ?? this.isPaid,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
