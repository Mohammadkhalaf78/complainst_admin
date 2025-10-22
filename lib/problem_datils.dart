

import 'package:complainst_admin/complaints_service.dart';
import 'package:complainst_admin/main.dart';
import 'package:complainst_admin/problem.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';

class ProblemDatils extends StatelessWidget {
  final Problem problem;
  ProblemDatils({super.key, required this.problem});
  final solveContrller = TextEditingController();
  final compaintservice = ComplaintsService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              // mainAxisAlignment: MainAxisAlignment.center,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  problem.title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text(problem.description ?? 'No description'),
                SizedBox(height: 12),
                problem.photo != null
                    ?
                      //  Image.network(problem.photo!)
                      CircleAvatar()
                    : CircleAvatar(),
                SizedBox(height: 22),

                TextField(
                  maxLines: 5,
                  controller: solveContrller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    hintText: 'write your solving here ',
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (solveContrller.text != null) {
                      await cloud
                          .from('problems')
                          .update({'solving': solveContrller.text.trim()})
                          .eq('id', problem.id)
                          .select()
                          .maybeSingle();
                      Get.snackbar('Done', 'your solve is uplwad');
                    } 
                  },
                  child: Text('uplwad your solve'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
