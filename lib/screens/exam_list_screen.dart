import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget{
  const ExamListScreen({super.key});

  List<Exam> get exams => [
    Exam(subject: 'Структурно програмирање', date: DateTime(2025, 5,29, 9, 0), rooms: ['lab3', 'lab2']),
    Exam(subject: 'Објектно програмирање', date: DateTime(2025, 6, 2, 9, 0), rooms: ['lab3', 'lab2']),
    Exam(subject: 'Напредно програмирање', date: DateTime(2025, 5, 29, 12, 0), rooms: ['lab13', 'lab12']),
    Exam(subject: 'Веб програмирање', date: DateTime(2025, 7 ,28, 9, 0), rooms: ['lab138', 'lab2','lab200ab']),
    Exam(subject: 'Бази на податоци', date: DateTime(2025, 5,27, 9, 0), rooms: ['lab3', 'lab2','lab200b']),
    Exam(subject: 'Вовед во наука на податоци', date: DateTime(2025, 5, 27, 8, 0), rooms: ['lab3', 'lab2','lab200b','lab17']),
    Exam(subject: 'Компјутески мрежи', date: DateTime(2025, 5,26, 9, 0), rooms: ['lab3', 'lab2','lab200ab']),
    Exam(subject: 'Оперативни системи', date: DateTime(2025, 5,27, 9, 0), rooms: ['lab3', 'lab2','lab200b']),
    Exam(subject: 'Софтверско инженерство', date: DateTime(2025, 5,27, 9, 0), rooms: ['lab3', 'lab138','lab200b']),
    Exam(subject: 'Електронска и мобилна трговија', date: DateTime(2025, 5,27, 9, 0), rooms: ['lab13', 'lab2','lab200b']),

  ]..sort((a,b) => a.date.compareTo(b.date));




  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: const Text('Распоред на испити 225001'),
       centerTitle: true,
       backgroundColor: Colors.blueAccent,
       foregroundColor: Colors.white,
     ),
     body: ListView.builder(
       padding: const EdgeInsets.all(8),
       itemCount: exams.length,
       itemBuilder: (context, index){
         final exam = exams[index];
         return ExamCard(
           exam: exam,
           onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam),),);
           },
         );
       },
     ),
     bottomNavigationBar: Container(
       padding: const EdgeInsets.all(12),
       color: Colors.blueAccent,
       child: Row(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           const Icon(Icons.list_alt,color: Colors.white),
           const SizedBox(width: 8),
           Text(
             "Вкупно испити ${exams.length}",
             style: const TextStyle(
               color: Colors.white,
               fontWeight: FontWeight.bold,
             ),
           ),

         ],
       ),
     ),
   );
  }

}