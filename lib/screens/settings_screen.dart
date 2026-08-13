import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/decision_service.dart';

class SettingsScreen extends StatelessWidget{
  final DecisionService service;
  const SettingsScreen({super.key,required this.service});
  @override Widget build(BuildContext context){
    final s=service.settings;
    return Scaffold(appBar:AppBar(title:const Text('Settings')),body:ListView(
      padding:const EdgeInsets.all(18),children:[
        DropdownButtonFormField<ThemeMode>(
          initialValue:s.themeMode,
          decoration:const InputDecoration(labelText:'Theme',border:OutlineInputBorder()),
          items:const[
            DropdownMenuItem(value:ThemeMode.system,child:Text('System')),
            DropdownMenuItem(value:ThemeMode.light,child:Text('Light')),
            DropdownMenuItem(value:ThemeMode.dark,child:Text('Dark')),
          ],
          onChanged:(v){if(v!=null)service.updateSettings(s.copyWith(themeMode:v));}),
        SwitchListTile(contentPadding:EdgeInsets.zero,value:s.animationsEnabled,title:const Text('Orbital animations'),
          onChanged:(v)=>service.updateSettings(s.copyWith(animationsEnabled:v))),
        const Divider(),
        const ListTile(leading:Icon(Icons.privacy_tip_outlined),title:Text('Privacy Policy'),
          subtitle:Text('Offline-first local decision storage.')),
        const ListTile(leading:Icon(Icons.description_outlined),title:Text('Terms and Conditions'),
          subtitle:Text('Decision-support usage terms.')),
        ListTile(leading:Icon(Icons.delete_forever_outlined,color:Theme.of(context).colorScheme.error),
          title:Text('Clear all decisions',style:TextStyle(color:Theme.of(context).colorScheme.error)),
          onTap:service.clearAll)
      ]));
  }
}
