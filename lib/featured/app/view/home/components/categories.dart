import 'package:flutter/material.dart';
import 'package:pet_app/utils/theme/text_theme.dart';
import 'package:pet_app/utils/types/colors.dart';

class CategoriesSlider extends StatefulWidget {
  const CategoriesSlider({super.key});

  @override
  _CategoriesSliderState createState() => _CategoriesSliderState();
}

class _CategoriesSliderState extends State<CategoriesSlider> {
  int selectIndex = 1; // Default selected category index

  final categories = [
    "All",
    "Cats",
    "Dogs",
    "Fish",
    "Pig",
    "Hamster", 
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title
          const Padding(
            padding: EdgeInsets.only(left: 32.0),
            child: PText(
              text: "Categories",
              size: 16,
            ),
          ),
          const SizedBox(height: 16),
          // slider category
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ListView.builder(
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() {
                    selectIndex = index;
                  });
                  // When a category is selected, you can filter the items (e.g. show only dogs)
                  print("Selected category: ${categories[index]}");
                },
                child: Container(
                  margin: EdgeInsets.only(left: index == 0 ? 32 : 8, right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: index == selectIndex
                        ? PColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: index == selectIndex
                          ? PColors.primary
                          : PColors.solid,
                    ),
                  ),
                  child: PText(
                    text: categories[index],
                    color: index == selectIndex ? PColors.light : PColors.dark,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
