import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/models.dart';

class OrbitBoard extends StatelessWidget{
  final DecisionItem decision;
  final void Function(DecisionOption option) onOptionTap;
  const OrbitBoard({super.key,required this.decision,required this.onOptionTap});

  @override Widget build(BuildContext context)=>LayoutBuilder(builder:(context,c){
    final size=math.min(c.maxWidth,c.maxHeight);
    final center=Offset(c.maxWidth/2,c.maxHeight/2);
    final radius=size*.33;
    return Stack(children:[
      Positioned.fill(child:CustomPaint(painter:_OrbitPainter(
        color:Theme.of(context).colorScheme.primary,
        options:decision.options.length,factors:decision.factors.length))),
      Positioned(left:center.dx-72,top:center.dy-72,child:Container(
        width:144,height:144,alignment:Alignment.center,padding:const EdgeInsets.all(16),
        decoration:BoxDecoration(shape:BoxShape.circle,
          color:Theme.of(context).colorScheme.primaryContainer,
          boxShadow:[BoxShadow(color:Colors.black.withValues(alpha:.14),blurRadius:24,offset:const Offset(0,12))]),
        child:Text(decision.title,textAlign:TextAlign.center,maxLines:4,
          overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.w900)))),
      ...List.generate(decision.options.length,(i){
        final a=-math.pi/2+2*math.pi*i/math.max(1,decision.options.length);
        final o=decision.options[i];
        return Positioned(left:center.dx+math.cos(a)*radius-44,top:center.dy+math.sin(a)*radius-44,
          child:GestureDetector(onTap:()=>onOptionTap(o),child:Container(
            width:88,height:88,alignment:Alignment.center,padding:const EdgeInsets.all(9),
            decoration:BoxDecoration(shape:BoxShape.circle,color:Color(o.colorValue),
              boxShadow:[BoxShadow(color:Colors.black.withValues(alpha:.15),blurRadius:16,offset:const Offset(0,8))]),
            child:Text(o.name,textAlign:TextAlign.center,maxLines:3,overflow:TextOverflow.ellipsis,
              style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w900)))));
      }),
    ]);
  });
}

class _OrbitPainter extends CustomPainter{
  final Color color;final int options,factors;
  _OrbitPainter({required this.color,required this.options,required this.factors});
  @override void paint(Canvas canvas,Size size){
    final c=size.center(Offset.zero),r=math.min(size.width,size.height)*.33;
    final p=Paint()..style=PaintingStyle.stroke..strokeWidth=2..color=color.withValues(alpha:.16);
    canvas.drawCircle(c,r,p);canvas.drawCircle(c,r*.66,p);
    final d=Paint()..color=color.withValues(alpha:.2);
    final count=math.max(6,factors*2);
    for(var i=0;i<count;i++){
      final a=2*math.pi*i/count;
      canvas.drawCircle(Offset(c.dx+math.cos(a)*r*.66,c.dy+math.sin(a)*r*.66),4,d);
    }
  }
  @override bool shouldRepaint(covariant _OrbitPainter old)=>old.options!=options||old.factors!=factors||old.color!=color;
}
