import 'package:flutter/material.dart';
import '../models/models.dart';

class DecisionFormSheet extends StatefulWidget{
  const DecisionFormSheet({super.key});
  @override State<DecisionFormSheet> createState()=>_DecisionFormSheetState();
}
class _DecisionFormSheetState extends State<DecisionFormSheet>{
  final keyForm=GlobalKey<FormState>();
  String title='',description='';
  final options=['',''];

  void addOption(){if(options.length<6)setState(()=>options.add(''));}

  void submit(){
    if(!(keyForm.currentState?.validate()??false))return;
    keyForm.currentState!.save();
    final clean=options.map((e)=>e.trim()).where((e)=>e.isNotEmpty).toList();
    if(clean.length<2)return;
    const colors=[0xFF6750A4,0xFF4F8CFF,0xFFFF8A65,0xFF2E8B57,0xFFD16BA5,0xFFE6A700];
    final now=DateTime.now();
    Navigator.pop(context,DecisionItem(
      id:now.microsecondsSinceEpoch.toString(),title:title,description:description,
      status:DecisionStatus.draft,
      options:List.generate(clean.length,(i)=>DecisionOption(
        id:'${now.microsecondsSinceEpoch}-o$i',name:clean[i],colorValue:colors[i%colors.length])),
      factors:const[
        DecisionFactor(id:'value',name:'Value',type:FactorType.benefit,weight:1),
        DecisionFactor(id:'cost',name:'Cost',type:FactorType.cost,weight:1),
        DecisionFactor(id:'risk',name:'Risk',type:FactorType.risk,weight:1),
        DecisionFactor(id:'feeling',name:'Feeling',type:FactorType.emotion,weight:1),
      ],
      scores:const[],chosenOptionId:null,createdAt:now,updatedAt:now));
  }

  @override Widget build(BuildContext context)=>SafeArea(child:Padding(
    padding:EdgeInsets.fromLTRB(20,8,20,MediaQuery.viewInsetsOf(context).bottom+20),
    child:Form(key:keyForm,child:ListView(shrinkWrap:true,children:[
      Text('New Decision',style:Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height:16),
      TextFormField(decoration:const InputDecoration(labelText:'Decision'),
        validator:(v)=>v==null||v.trim().isEmpty?'Enter the decision':null,
        onSaved:(v)=>title=v!.trim()),
      const SizedBox(height:12),
      TextFormField(minLines:2,maxLines:4,decoration:const InputDecoration(labelText:'Context'),
        onSaved:(v)=>description=v?.trim()??''),
      const SizedBox(height:16),
      ...List.generate(options.length,(i)=>Padding(padding:const EdgeInsets.only(bottom:10),
        child:TextFormField(decoration:InputDecoration(labelText:'Option ${i+1}'),
          validator:i<2?(v)=>v==null||v.trim().isEmpty?'Enter option ${i+1}':null:null,
          onChanged:(v)=>options[i]=v))),
      Align(alignment:Alignment.centerLeft,child:TextButton.icon(
        onPressed:addOption,icon:const Icon(Icons.add),label:const Text('Add option'))),
      FilledButton(onPressed:submit,child:const Text('Create decision')),
    ]))));
}
