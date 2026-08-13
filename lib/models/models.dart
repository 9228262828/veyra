import 'package:flutter/material.dart';

enum DecisionStatus{draft,active,decided}
enum FactorType{benefit,cost,risk,emotion}

class DecisionOption{
  final String id,name;
  final int colorValue;
  const DecisionOption({required this.id,required this.name,required this.colorValue});
  Map<String,dynamic> toJson()=>{'id':id,'name':name,'colorValue':colorValue};
  factory DecisionOption.fromJson(Map<String,dynamic> j)=>DecisionOption(
    id:j['id'],name:j['name'],colorValue:(j['colorValue'] as num).toInt());
}

class DecisionFactor{
  final String id,name;
  final FactorType type;
  final double weight;
  const DecisionFactor({required this.id,required this.name,required this.type,required this.weight});
  Map<String,dynamic> toJson()=>{'id':id,'name':name,'type':type.name,'weight':weight};
  factory DecisionFactor.fromJson(Map<String,dynamic> j)=>DecisionFactor(
    id:j['id'],name:j['name'],
    type:FactorType.values.firstWhere((e)=>e.name==j['type'],orElse:()=>FactorType.benefit),
    weight:(j['weight'] as num).toDouble());
}

class DecisionScore{
  final String optionId,factorId;
  final double score;
  const DecisionScore({required this.optionId,required this.factorId,required this.score});
  Map<String,dynamic> toJson()=>{'optionId':optionId,'factorId':factorId,'score':score};
  factory DecisionScore.fromJson(Map<String,dynamic> j)=>DecisionScore(
    optionId:j['optionId'],factorId:j['factorId'],score:(j['score'] as num).toDouble());
}

class DecisionItem{
  final String id,title,description;
  final DecisionStatus status;
  final List<DecisionOption> options;
  final List<DecisionFactor> factors;
  final List<DecisionScore> scores;
  final String? chosenOptionId;
  final DateTime createdAt,updatedAt;
  const DecisionItem({
    required this.id,required this.title,required this.description,required this.status,
    required this.options,required this.factors,required this.scores,
    required this.chosenOptionId,required this.createdAt,required this.updatedAt});
  DecisionItem copyWith({
    DecisionStatus? status,List<DecisionScore>? scores,String? chosenOptionId,DateTime? updatedAt})=>
    DecisionItem(id:id,title:title,description:description,status:status??this.status,
      options:options,factors:factors,scores:scores??this.scores,
      chosenOptionId:chosenOptionId??this.chosenOptionId,createdAt:createdAt,
      updatedAt:updatedAt??this.updatedAt);
  Map<String,dynamic> toJson()=>{
    'id':id,'title':title,'description':description,'status':status.name,
    'options':options.map((e)=>e.toJson()).toList(),
    'factors':factors.map((e)=>e.toJson()).toList(),
    'scores':scores.map((e)=>e.toJson()).toList(),
    'chosenOptionId':chosenOptionId,'createdAt':createdAt.toIso8601String(),
    'updatedAt':updatedAt.toIso8601String()};
  factory DecisionItem.fromJson(Map<String,dynamic> j)=>DecisionItem(
    id:j['id'],title:j['title'],description:j['description']??'',
    status:DecisionStatus.values.firstWhere((e)=>e.name==j['status'],orElse:()=>DecisionStatus.draft),
    options:(j['options'] as List).map((e)=>DecisionOption.fromJson(Map<String,dynamic>.from(e))).toList(),
    factors:(j['factors'] as List).map((e)=>DecisionFactor.fromJson(Map<String,dynamic>.from(e))).toList(),
    scores:(j['scores'] as List).map((e)=>DecisionScore.fromJson(Map<String,dynamic>.from(e))).toList(),
    chosenOptionId:j['chosenOptionId'],
    createdAt:DateTime.parse(j['createdAt']),updatedAt:DateTime.parse(j['updatedAt']));
}

class VeyraSettings{
  final ThemeMode themeMode;
  final bool animationsEnabled;
  const VeyraSettings({this.themeMode=ThemeMode.system,this.animationsEnabled=true});
  VeyraSettings copyWith({ThemeMode? themeMode,bool? animationsEnabled})=>
    VeyraSettings(themeMode:themeMode??this.themeMode,animationsEnabled:animationsEnabled??this.animationsEnabled);
  Map<String,dynamic> toJson()=>{'themeMode':themeMode.name,'animationsEnabled':animationsEnabled};
  factory VeyraSettings.fromJson(Map<String,dynamic> j)=>VeyraSettings(
    themeMode:ThemeMode.values.firstWhere((e)=>e.name==(j['themeMode']??'system'),orElse:()=>ThemeMode.system),
    animationsEnabled:j['animationsEnabled']??true);
}
