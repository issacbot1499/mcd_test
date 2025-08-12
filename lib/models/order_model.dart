class OrderModel {
  final int id;
  final OrderType type;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? completedAt;
  final int? processingBotId;

  OrderModel({
    required this.id,
    required this.type,
    this.status = OrderStatus.pending,
    required this.createdAt,
    this.completedAt,
    this.processingBotId,
  });

  OrderModel copyWith({
    int? id,
    OrderType? type,
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
    int? processingBotId,
  }) {
    return OrderModel(
      id: id ?? this.id,
      type: type ?? this.type,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      processingBotId: processingBotId ?? this.processingBotId,
    );
  }
}

enum OrderType { normal, vip }

enum OrderStatus { pending, processing, completed }
