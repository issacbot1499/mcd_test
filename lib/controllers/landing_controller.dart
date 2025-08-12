import 'dart:async';

import 'package:get/get.dart';
import 'package:mcd_test/models/bot_model.dart';

import '../models/order_model.dart';

class LandingController extends GetxController {
  RxList<BotModel> botList = <BotModel>[].obs;

  RxList<OrderModel> orderList = <OrderModel>[].obs;

  int _nextOrderId = 1;
  int _nextBotId = 1;

  static const timeToProcessOrder = 10;

  Timer? _ticker;

  @override
  void onInit() {
    super.onInit();

    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      botList.refresh();
    });
  }

  @override
  void onClose() {
    _ticker?.cancel();
    super.onClose();
  }

  void createNormalOrder() {
    final order = OrderModel(
      id: _nextOrderId,
      type: OrderType.normal,
      createdAt: DateTime.now(),
    );

    orderList.add(order);
    _nextOrderId++;

    _assignOrderToIdleBot();
  }

  void createVipOrder() {
    final order = OrderModel(
      id: _nextOrderId,
      type: OrderType.vip,
      createdAt: DateTime.now(),
    );

    final lastVipIndex =
        orderList.lastIndexWhere((order) => order.type == OrderType.vip);

    if (lastVipIndex != -1) {
      orderList.insert(0, order);
    } else {
      orderList.insert(lastVipIndex + 1, order);
    }

    _nextOrderId++;

    _assignOrderToIdleBot();
  }

  List<OrderModel> get pendingOrders =>
      orderList.where((order) => order.status == OrderStatus.pending).toList();

  List<OrderModel> get processingOrders => orderList
      .where((order) => order.status == OrderStatus.processing)
      .toList();

  List<OrderModel> get completeOrders => orderList
      .where((order) => order.status == OrderStatus.completed)
      .toList();

  void _assignOrderToIdleBot() {
    BotModel? idleBot =
        botList.firstWhereOrNull((bot) => bot.status == BotStatus.idle);

    if (idleBot == null) return;

    //Get Vip order first
    OrderModel? pendingOrder = orderList.firstWhereOrNull(
      (order) =>
          order.status == OrderStatus.pending && order.type == OrderType.vip,
    );

    //Get normal if no pending vip orders
    pendingOrder ??= orderList.firstWhereOrNull(
      (order) =>
          order.status == OrderStatus.pending && order.type == OrderType.normal,
    );

    if (pendingOrder != null) {
      int orderIndex =
          orderList.indexWhere((order) => order.id == pendingOrder!.id);
      int botIndex = botList.indexWhere((bot) => bot.id == idleBot.id);

      botList[botIndex] = botList[botIndex].copyWith(
        status: BotStatus.working,
        processingOrderId: pendingOrder.id,
        startProcessingAt: DateTime.now(),
      );

      orderList[orderIndex] = orderList[orderIndex].copyWith(
        status: OrderStatus.processing,
        processingBotId: idleBot.id,
      );

      Timer(const Duration(seconds: timeToProcessOrder), () {
        _completeOrder(pendingOrder!.id, idleBot.id);
      });
    }
  }

  void _completeOrder(int orderId, int botId) {
    int orderIndex = orderList.indexWhere((order) => order.id == orderId);
    int botIndex = botList.indexWhere((bot) => bot.id == botId);

    if (orderIndex != -1 && botIndex != -1) {
      orderList[orderIndex] = orderList[orderIndex].copyWith(
        status: OrderStatus.completed,
        completedAt: DateTime.now(),
      );

      botList[botIndex] = botList[botIndex].copyWith(
        status: BotStatus.idle,
        processingOrderId: null,
        startProcessingAt: null,
      );

      _assignOrderToIdleBot();
    }
  }

  void addBot() {
    final bot = BotModel(id: _nextBotId, status: BotStatus.idle);

    botList.add(bot);
    _nextBotId++;

    _assignOrderToIdleBot();
  }

  void removeBot() {
    if (botList.isNotEmpty) {
      final lastBot = botList.last;

      if (lastBot.processingOrderId != null) {
        _undoOrder(lastBot.processingOrderId!);
      }

      botList.removeLast();
    }
  }

  void _undoOrder(int orderId) {
    int orderIndex = orderList.indexWhere((order) => order.id == orderId);

    if (orderIndex != -1) {
      orderList[orderIndex] = orderList[orderIndex].copyWith(
        status: OrderStatus.pending,
        processingBotId: null,
      );
    }
  }
}
