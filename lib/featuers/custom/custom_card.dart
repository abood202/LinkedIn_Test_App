import 'package:flutter/material.dart';
import 'custom_text.dart';

class CustomCard<T> extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.title,
    required this.listItem,
    required this.itemBuilder,
  });

  final String title;
  final List<T> listItem;

  /// دالة تبني شكل كل عنصر في القائمة
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return listItem.isEmpty
        ? SizedBox.shrink()
        : Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.symmetric(
                horizontal: BorderSide(width: 0.5, color: Colors.grey.shade400),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: title,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 5),
                Column(
                  children: List.generate(
                    listItem.length,
                    (index) {
                      final item = listItem[index];
                      return Column(
                        children: [
                          itemBuilder(context, item, index),
                          const Divider(height: 0),
                        ],
                      );
                      },
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
