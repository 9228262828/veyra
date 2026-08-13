import 'package:flutter/material.dart';
import '../services/decision_service.dart';
import '../widgets/orbit_board.dart';
import 'scoring_screen.dart';
import 'result_screen.dart';

class LabScreen extends StatelessWidget{
  final DecisionService service;final String decisionId;
  const LabScreen({super.key,required this.service,required this.decisionId});
  @override Widget build(BuildContext context){
    final d=service.decisions.firstWhere((e)=>e.id==decisionId);
    return Scaffold(appBar:AppBar(title:const Text('Decision Lab')),
      body:Column(children:[
        Expanded(child:OrbitBoard(decision:d,onOptionTap:(o)=>Navigator.push(context,
          MaterialPageRoute(builder:(_)=>ScoringScreen(service:service,decisionId:decisionId,optionId:o.id))))),
        Padding(padding:const EdgeInsets.all(18),child:FilledButton.icon(
          onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ResultScreen(service:service,decisionId:decisionId))),
          icon:const Icon(Icons.fingerprint_outlined),label:const Text('Decision Fingerprint')))
      ]));
  }
}
