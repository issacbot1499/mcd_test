import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mcd_test/controllers/landing_controller.dart';
import 'package:mcd_test/pages/landing/components/item_bot.dart';

import '../../constants/app_colors.dart';
import '../../models/order_model.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final LandingController _landingController = Get.put(LandingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(
          'McDonald',
          style: TextStyle(
            color: AppColors.accentColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: _body(),
    );
  }

  Widget _body() {
    return Container(
      color: Colors.white,
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildBotsPanel(),
          _buildOrderPanel(),
          _buildActionPanel(),
        ],
      ),
    );
  }

  Widget _buildBotsPanel() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.secondaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Bot manager', style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),),
              ),
              Row(
                children: [
                  ElevatedButton(
                      onPressed: () {
                        _landingController.addBot();
                      },
                      child: const Row(
                        children: [
                          Icon(Icons.add),
                          Text(
                            'bot',
                            style: TextStyle(),
                          )
                        ],
                      )),
                  const SizedBox(width: 8),
                  ElevatedButton(
                      onPressed: () {
                        _landingController.removeBot();
                      },
                      child: const Row(
                        children: [
                          Icon(Icons.remove),
                          Text(
                            'bot',
                            style: TextStyle(),
                          )
                        ],
                      ))
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(color: Colors.grey,),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              final botList = _landingController.botList;

              return Scrollbar(
                thumbVisibility: true,
                trackVisibility: true,
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return ItemBot(bot: botList[index]);
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 4);
                  },
                  itemCount: botList.length,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderPanel() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              children: OrderStatus.values
                  .map((orderStatus) => Expanded(
                          child: Text(
                        orderStatus.name.toUpperCase().toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )))
                  .toList(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Obx(() {
                      final pendingList = _landingController.pendingOrders;
              
                      return ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final pendingOrder = pendingList[index];
                            return Text(
                              pendingOrder.id.toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 4);
                          },
                          itemCount: pendingList.length);
                    }),
                  ),
                  Expanded(child: Obx(() {
                    final processingList = _landingController.processingOrders;
              
                    return ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final processingOrder = processingList[index];
                          return Text(
                            processingOrder.id.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 4);
                        },
                        itemCount: processingList.length);
                  })),
                  Expanded(child: Obx(() {
                    final completeList = _landingController.completeOrders;
              
                    return ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final completeOrder = completeList[index];
                          return Text(
                            completeOrder.id.toString(),
                            style: TextStyle(
                              color: AppColors.greenColor,
                              fontWeight: FontWeight.w500,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 4);
                        },
                        itemCount: completeList.length);
                  })),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionPanel() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all(AppColors.secondaryColor),
                ),
                onPressed: () {
                  _landingController.createNormalOrder();
                },
                child: Text(
                  'Add normal order',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                  ),
                )),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all(AppColors.primaryColor),
                ),
                onPressed: () {
                  _landingController.createVipOrder();
                },
                child: Text(
                  'Add VIP order',
                  style: TextStyle(
                    color: AppColors.accentColor,
                  ),
                )),
          )
        ],
      ),
    );
  }
}
