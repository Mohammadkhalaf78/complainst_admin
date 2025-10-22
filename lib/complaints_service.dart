import 'dart:convert';

import 'package:complainst_admin/main.dart';
import 'package:complainst_admin/problem.dart';
import 'package:get/get.dart';

class ComplaintsService {
  Future<List<Problem>> loadComplaints() async {
    // final title = await cloud.from('problems').select('title');
    final data = await cloud.from('problems').select();
    final list = List<Map<String, dynamic>>.from(data as List);
    return list.map((e) => Problem.fromJson(e)).toList();
  }

  Future<List<Problem>> loadDatiels() async {
    final data = await cloud.from('problems').select();
    final problems = ProblemFromJson(json.encode(data));
    return problems;
  }


}
