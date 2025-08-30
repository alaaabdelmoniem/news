import 'package:flutter/material.dart';
import 'package:news_app/models/category_card_model.dart';
import 'package:news_app/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});
  final List<CategoryCardModel> cards = const [
    CategoryCardModel(
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSN_TjxOTzBMzR0S8wXzLNPxuy_x5oDFq5gsQ&s',
      categoryName: 'Business',
    ),
    CategoryCardModel(
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHcIpb4mpRkAQVcFYGYSSSbEQVPZnKpHxR-A&s',
      categoryName: 'Entertainment',

    ),
    CategoryCardModel(
      image: 'https://img.freepik.com/free-vector/people-showcasing-different-types-ways-access-news_53876-66059.jpg?semt=ais_hybrid&w=740',
      categoryName: 'General',

    ),
    CategoryCardModel(
      image: 'https://img.freepik.com/free-photo/close-up-doctor-with-stethoscope_23-2149191355.jpg?semt=ais_hybrid&w=740&q=80',
      categoryName: 'Health',

    ),
    CategoryCardModel(
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOV3OirmHTxOrxoKYBDI-wHCdRBP-mBJo4cw&s',
      categoryName: 'Science',

    ),
    CategoryCardModel(
      image: 'https://www.repstatic.it/content/nazionale/img/2025/07/03/231355551-6b57fd1f-638e-429a-ba6b-c0dec728d2c2.jpg',
      categoryName: 'Sports',

    ),
    CategoryCardModel(
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaCj_4ooUUzbfWKOV2WvqDdjNavn0tW8TdaCz6lOlllueiYPPaZ5TSvQ91hPqOP9uRp8s&usqp=CAU',
      categoryName: 'Technology',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cards.length,
        itemBuilder: (context, idx) {
          return CategoryCard(card: cards[idx]);
        },
      ),
    );
  }
}
