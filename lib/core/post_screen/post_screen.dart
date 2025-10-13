import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:intern_task/core/list_screen/list_screen_controller.dart';
import 'package:intern_task/widgets/custom_app_bar.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final controller = Get.put(ListScreenController());
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final int index = Get.arguments as int;
    final item = controller.listData[index];

    return Scaffold(
      appBar: CustomAppBar(
        center: false,
        title: "Post",
        iconButton: IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  Text(
                    item.body,
                    style: const TextStyle(fontSize: 18, height: 1.4),
                  ),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 19),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Row(
                          children: [
                            Icon(
                              Icons.favorite_border,
                              color: Colors.grey,
                              size: 22,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "67",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.comment, color: Colors.grey, size: 22),
                            SizedBox(width: 6),
                            Text(
                              "32",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.share, color: Colors.grey, size: 22),
                            SizedBox(width: 6),
                            Text(
                              "5",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    width: 160,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: DropdownButton<String>(
                        hint: const Text(
                          'Most Relevant',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        dropdownColor: const Color(0xFFD3D3D3),
                        underline: const SizedBox(),
                        isExpanded: true,
                        value: selectedValue,
                        items: ['Most Relevant', 'Newest', 'Oldest']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ListTile(
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFFF6DEC5),
                      backgroundImage: AssetImage("assets/images/men1.jpg"),
                    ),
                    title: Row(
                      children: const [
                        Text(
                          "Sophia Clark",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 6),
                        Text(
                          "·Nov  9 ",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Sounds amazing! Where exactly did you go?"),
                        const SizedBox(height: 6),
                        Row(
                          children: const [
                            Icon(
                              Icons.thumb_up_alt_outlined,
                              size: 18,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4),
                            Text("25"),
                            SizedBox(width: 12),
                            Icon(
                              Icons.thumb_down_alt_outlined,
                              size: 18,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4),
                            Text("2"),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: ListTile(
                      leading: const CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFFF6DEC5),
                        backgroundImage: AssetImage("assets/images/men1.jpg"),
                      ),
                      title: Row(
                        children: const [
                          Text(
                            "Ethan Carter",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "·  Nov 9",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("I'm so jealous! I need a break too."),
                          const SizedBox(height: 6),
                          Row(
                            children: const [
                              Icon(
                                Icons.thumb_up_alt_outlined,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4),
                              Text("18"),
                              SizedBox(width: 12),
                              Icon(
                                Icons.thumb_down_alt_outlined,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4),
                              Text("1"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: ListTile(
                      leading: const CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFFF6DEC5),
                        backgroundImage: AssetImage("assets/images/men1.jpg"),
                      ),
                      title: Row(
                        children: const [
                          Text(
                            "Sophia Clark",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "·  Nov 9",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("I'm so jealous! I need a break too."),
                          const SizedBox(height: 6),
                          Row(
                            children: const [
                              Icon(
                                Icons.thumb_up_alt_outlined,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4),
                              Text("18"),
                              SizedBox(width: 12),
                              Icon(
                                Icons.thumb_down_alt_outlined,
                                size: 18,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4),
                              Text("1"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade300, width: 1),
                ),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFFF6DEC5),
                    backgroundImage: AssetImage("assets/images/men1.jpg"),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Add',
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),

                        filled: true,
                        fillColor: Colors.grey.withOpacity(0.3),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 0,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.image, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
