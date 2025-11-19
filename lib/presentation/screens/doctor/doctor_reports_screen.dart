import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:retnoscan/data/models/case_model.dart';
import 'package:retnoscan/data/repositories/case_repository.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../data/local/mock_firestore.dart';

class DoctorReportsScreen extends StatefulWidget {
  final String doctorId;

  const DoctorReportsScreen({super.key, required this.doctorId});

  @override
  State<DoctorReportsScreen> createState() => _DoctorReportsScreenState();
}

class _DoctorReportsScreenState extends State<DoctorReportsScreen> {
  final CaseRepository _repo = CaseRepository();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2647),
      appBar: AppBar(
        title: const Text(
          'Doctor Reports',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF144272),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<List<CaseModel>>(
        stream: _repo.streamDoctorCases(widget.doctorId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.white));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No reports yet',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            );
          }

          final cases = snapshot.data!;

          // Count how many cases per disease
          final Map<String, int> diseaseCount = {};
          for (var c in cases) {
            if (c.diseasePrediction != 'Pending Diagnosis') {
              diseaseCount[c.diseasePrediction] =
                  (diseaseCount[c.diseasePrediction] ?? 0) + 1;
            }
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reviewed Cases',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                // 🔹 Cases list
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cases.length,
                  itemBuilder: (context, index) {
                    final c = cases[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(c.imageUrl,
                              width: 64, height: 64, fit: BoxFit.cover),
                        ),
                        title: Text(
                          c.diseasePrediction,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                        subtitle: Text(
                          'Patient: ${c.patientName}\nConfidence: ${(c.confidence ?? 0) * 100}%',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        isThreeLine: true,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // 🔹 Chart Section
                const Text(
                  'Disease Distribution',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white24),
                  ),
                  height: 300,
                  child: BarChart(
                    BarChartData(
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final keys = diseaseCount.keys.toList();
                              if (value.toInt() < keys.length) {
                                return Text(
                                  keys[value.toInt()],
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 10),
                                  overflow: TextOverflow.ellipsis,
                                );
                              }
                              return const SizedBox();
                            },
                          ),
                        ),
                      ),
                      barGroups: List.generate(diseaseCount.length, (index) {
                        final count = diseaseCount.values.elementAt(index);
                        return BarChartGroupData(x: index, barRods: [
                          BarChartRodData(
                            toY: count.toDouble(),
                            color: Colors.blueAccent,
                            width: 16,
                            borderRadius: BorderRadius.circular(4),
                          )
                        ]);
                      }),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
