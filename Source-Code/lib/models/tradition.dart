import 'package:material_ui/material_ui.dart';

class TraditionItem {
  final String id;
  final String title;
  final String region;
  final String category;
  final String season;
  final String summary;
  final List<String> practices;
  final String culturalSignificance;
  final IconData icon;
  final Color accentColor;
  final String imagePath;

  const TraditionItem({
    required this.id,
    required this.title,
    required this.region,
    required this.category,
    required this.season,
    required this.summary,
    required this.practices,
    required this.culturalSignificance,
    required this.icon,
    required this.accentColor,
    required this.imagePath,
  });
}

class HarvestFestival {
  final String id;
  final String name;
  final String region;
  final String month;
  final String featuredCrop;
  final String description;
  final List<String> traditions;
  final Color accentColor;

  const HarvestFestival({
    required this.id,
    required this.name,
    required this.region,
    required this.month,
    required this.featuredCrop,
    required this.description,
    required this.traditions,
    required this.accentColor,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
