import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class DecisionService extends ChangeNotifier{
  static const _d='veyra_decisions',_s='veyra_settings';
  List<DecisionItem> decisions=[];
  VeyraSettings settings=const VeyraSettings();
  bool loaded=false;

  Future<void> load() async{
    final p=await SharedPreferences.getInstance();
    final raw=p.getString(_d);
    if(raw!=null){
      try{decisions=(jsonDecode(raw) as List)
        .map((e)=>DecisionItem.fromJson(Map<String,dynamic>.from(e))).toList();}
      catch(_){decisions=[];}
    }
    final rs=p.getString(_s);
    if(rs!=null){
      try{settings=VeyraSettings.fromJson(Map<String,dynamic>.from(jsonDecode(rs)));}
      catch(_){}
    }
    loaded=true;notifyListeners();
  }

  Future<void> _save() async{
    final p=await SharedPreferences.getInstance();
    await p.setString(_d,jsonEncode(decisions.map((e)=>e.toJson()).toList()));
    await p.setString(_s,jsonEncode(settings.toJson()));
  }

  Future<void> add(DecisionItem d) async{decisions=[d,...decisions];await _save();notifyListeners();}
  Future<void> remove(String id) async{decisions=decisions.where((e)=>e.id!=id).toList();await _save();notifyListeners();}

  Future<void> score(String did,String oid,String fid,double value) async{
    final d=decisions.firstWhere((e)=>e.id==did);
    final next=[...d.scores.where((s)=>!(s.optionId==oid&&s.factorId==fid)),
      DecisionScore(optionId:oid,factorId:fid,score:value.clamp(0.0,10.0))];
    final updated=d.copyWith(status:DecisionStatus.active,scores:next,updatedAt:DateTime.now());
    decisions=decisions.map((e)=>e.id==did?updated:e).toList();
    await _save();notifyListeners();
  }

  double total(DecisionItem d,DecisionOption o){
    double t=0;
    for(final f in d.factors){
      final m=d.scores.where((s)=>s.optionId==o.id&&s.factorId==f.id);
      if(m.isNotEmpty)t+=m.first.score*f.weight;
    }
    return t;
  }

  DecisionOption? best(DecisionItem d){
    if(d.options.isEmpty)return null;
    var best=d.options.first;var bs=total(d,best);
    for(final o in d.options.skip(1)){final s=total(d,o);if(s>bs){best=o;bs=s;}}
    return best;
  }

  Future<void> choose(String did,String oid) async{
    final d=decisions.firstWhere((e)=>e.id==did);
    final u=d.copyWith(status:DecisionStatus.decided,chosenOptionId:oid,updatedAt:DateTime.now());
    decisions=decisions.map((e)=>e.id==did?u:e).toList();await _save();notifyListeners();
  }

  Future<void> updateSettings(VeyraSettings s) async{settings=s;await _save();notifyListeners();}
  Future<void> clearAll() async{decisions=[];await _save();notifyListeners();}
}
