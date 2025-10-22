import 'package:meta/meta.dart';
import 'dart:convert';

// If you use Supabase elsewhere, keep the import; otherwise it can be removed
import 'package:supabase_flutter/supabase_flutter.dart';

List<Problem> ProblemFromJson(String str) => List<Problem>.from(json.decode(str).map((x) => Problem.fromJson(x)));

String ProblemToJson(List<Problem> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Problem {
  final int id;
  final String title;
  final String? description;
  final String? photo;
  final String? solving;

  Problem({
    required this.id,
    required this.title,
    this.description,
    this.photo,
    this.solving,
  });

  factory Problem.fromJson(Map<String, dynamic> json) {
    return Problem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString(),
      // accept either "image_url" or "photo" keys coming from different APIs
      photo: json['image_url']?.toString() ?? json['photo']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'photo': photo,
  };
}
