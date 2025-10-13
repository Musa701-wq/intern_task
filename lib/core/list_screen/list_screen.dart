import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:intern_task/core/list_screen/list_screen_controller.dart';
import 'package:intern_task/widgets/custom_app_bar.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final controller = Get.put(ListScreenController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Threads",
        center: true,
        button: true,

        iconButton: IconButton(
          onPressed: () {},
          iconSize: 30,
          icon: const Icon(Icons.add),
        ),
      ),
      body: Obx(() {
        if (controller.listData.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.listData.length,
          itemBuilder: (context, index) {
            final item = controller.listData[index];
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 5),
              horizontalTitleGap: 10,
              onTap: () {
                Get.toNamed('/detail', arguments: index);
              },
              leading: Transform.translate(
                offset: const Offset(0, -29),
                child: const CircleAvatar(
                  backgroundColor: Color(0xFFF6DEC5),
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/men1.jpg"),
                ),
              ),
              title: Text(
                item.title,
                maxLines: 1,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              subtitle: Column(
                children: [
                  Align(
                    alignment: AlignmentGeometry.topLeft,
                    child: Text(
                      item.body,
                      maxLines: 4,
                      style: const TextStyle(
                        color: Color(0xFF6185A9),
                        fontSize: 17,
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.topLeft,
                    child: Text(
                      "1d",
                      style: const TextStyle(
                        color: Color(0xFF6185A9),
                        fontSize: 17,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
