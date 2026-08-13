import 'package:flutter/material.dart';
import '../services/decision_service.dart';

class ScoringScreen extends StatelessWidget{
  final DecisionService service;final String decisionId,optionId;
  const ScoringScreen({super.key,required this.service,required this.decisionId,required this.optionId});
  @override Widget build(BuildContext context){
    final d=service.decisions.firstWhere((e)=>e.id==decisionId);
    final o=d.options.firstWhere((e)=>e.id==optionId);
    return Scaffold(appBar:AppBar(title:Text(o.name)),body:ListView(
      padding:const EdgeInsets.all(18),children:[
        Text('Score this option',style:Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height:14),
        ...d.factors.map((f){
          final m=d.scores.where((s)=>s.optionId==o.id&&s.factorId==f.id);
          final current=m.isEmpty?5.0:m.first.score;
          return Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[
            Row(children:[Expanded(child:Text(f.name,style:const TextStyle(fontWeight:FontWeight.w900))),
              Text(current.toStringAsFixed(0))]),
            Slider(value:current,min:0,max:10,divisions:10,onChanged:(v)=>service.score(d.id,o.id,f.id,v))
          ])));
        })
      ]));
  }
}
