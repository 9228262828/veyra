import 'package:flutter/material.dart';
import 'services/decision_service.dart';
import 'screens/home_screen.dart';

class VeyraApp extends StatefulWidget{
  const VeyraApp({super.key});
  @override State<VeyraApp> createState()=>_VeyraAppState();
}
class _VeyraAppState extends State<VeyraApp>{
  final service=DecisionService();
  @override void initState(){super.initState();service.load();}
  @override void dispose(){service.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>AnimatedBuilder(
    animation:service,
    builder:(context,_){
      if(!service.loaded){
        return const MaterialApp(debugShowCheckedModeBanner:false,
          home:Scaffold(body:Center(child:CircularProgressIndicator())));
      }
      return MaterialApp(
        debugShowCheckedModeBanner:false,
        title:'Veyra',
        themeMode:service.settings.themeMode,
        theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(
          seedColor:const Color(0xFF6750A4),secondary:const Color(0xFF4F8CFF))),
        darkTheme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(
          seedColor:const Color(0xFFB39DDB),brightness:Brightness.dark)),
        home:HomeScreen(service:service),
      );
    });
}
