import 'package:flutter/material.dart';
import 'package:news_app/models/category_card_model.dart';
import 'package:news_app/views/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.card});
  final CategoryCardModel card;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return CategoryView(categoryName:card.categoryName ,);
            },
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 13),
        height: 120,
        width: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          image: DecorationImage(
            image: NetworkImage(card.image),
            fit: BoxFit.fill,
          ),
        ),
        child: Center(
          child: Text(
            card.categoryName,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}
