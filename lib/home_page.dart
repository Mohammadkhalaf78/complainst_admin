import 'package:complainst_admin/complaints_service.dart';
import 'package:complainst_admin/problem.dart';
import 'package:complainst_admin/problem_datils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final problems = <Problem>[].obs;
  final complaintService = ComplaintsService();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showComplaint();
  }

  Future<void> showComplaint() async {
    problems.value = await complaintService.loadComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('complaint Admin')),

      body: ListView.builder(
        itemCount: problems.length,
        itemBuilder: (ctx, index) => problems.isEmpty
            ? Center(child: CircularProgressIndicator())
            : Obx(
                () => Container(
                  margin: EdgeInsets.only(left: 18, right: 18, top: 18),

                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(171, 173, 173, 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    onTap: () {
                    

                      Get.to(() => ProblemDatils(problem: problems[index]));
                    },
                    hoverColor: const Color.fromARGB(255, 237, 237, 236),
                    title: Text(
                      '${problems[index].title} ',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                    ),
                    subtitle: Text(
                      maxLines: 3,
                      "${problems[index].description}",
                    ),
                    leading: problems[index].photo != null
                        ? CircleAvatar()
                        //Image.network(problems[index].photo!)
                        : CircleAvatar(),
                  ),
                ),
              ),
      ),
    );
  }
}
