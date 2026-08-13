import 'package:flutter/material.dart';
import '../services/decision_service.dart';

class ResultScreen extends StatelessWidget{
  final DecisionService service;final String decisionId;
  const ResultScreen({super.key,required this.service,required this.decisionId});
  @override Widget build(BuildContext context){
    final d=service.decisions.firstWhere((e)=>e.id==decisionId);
    final ranked=[...d.options]..sort((a,b)=>service.total(d,b).compareTo(service.total(d,a)));
    final best=service.best(d);
    return Scaffold(appBar:AppBar(title:const Text('Decision Fingerprint')),body:ListView(
      padding:const EdgeInsets.all(20),children:[
        Text(d.title,style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w900)),
        const SizedBox(height:18),
        ...ranked.map((o){
          final total=service.total(d,o);
          final max=ranked.isEmpty?1.0:service.total(d,ranked.first).clamp(1.0,double.infinity);
          return Padding(padding:const EdgeInsets.only(bottom:12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Row(children:[Expanded(child:Text(o.name,style:const TextStyle(fontWeight:FontWeight.w800))),
              Text(total.toStringAsFixed(1))]),
            const SizedBox(height:6),
            LinearProgressIndicator(value:(total/max).clamp(0.0,1.0),color:Color(o.colorValue))
          ]));
        }),
        if(best!=null)Container(margin:const EdgeInsets.only(top:20),padding:const EdgeInsets.all(20),
          decoration:BoxDecoration(color:Color(best.colorValue).withValues(alpha:.12),borderRadius:BorderRadius.circular(24)),
          child:Column(children:[
            const Text('Strongest signal',style:TextStyle(fontWeight:FontWeight.w800)),
            const SizedBox(height:6),
            Text(best.name,style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w900)),
            const SizedBox(height:12),
            FilledButton(onPressed:()=>service.choose(d.id,best.id),child:const Text('Choose this option'))
          ]))
      ]));
  }
}
