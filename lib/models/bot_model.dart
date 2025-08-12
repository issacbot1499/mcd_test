import 'package:mcd_test/controllers/landing_controller.dart';

class BotModel {
  final int id;
  final BotStatus status;
  final int? processingOrderId;
  final DateTime? startProcessingAt;

  BotModel({
    required this.id,
    required this.status,
    this.processingOrderId,
    this.startProcessingAt,
  });

  BotModel copyWith({
    int? id,
    BotStatus? status,
    int? processingOrderId,
    DateTime? startProcessingAt,
  }) {
    return BotModel(
      id: id ?? this.id,
      status: status ?? this.status,
      processingOrderId: processingOrderId,
      startProcessingAt: startProcessingAt,
    );
  }

  int? get remainingSeconds {
    if (startProcessingAt == null) return null;

    final elapsed = DateTime.now().difference(startProcessingAt!).inSeconds;
    final remaining = LandingController.timeToProcessOrder - elapsed;
    return remaining > 0 ? remaining : 0;
  }
}

enum BotStatus { idle, working }
