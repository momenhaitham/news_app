import 'package:flutter/material.dart';

class SourcesTabsBuilder extends StatelessWidget {
  String txt;
  bool isSelected;
  TextStyle txtStyle;

  SourcesTabsBuilder({
    required this.txt,
    required this.isSelected,
    required this.txtStyle
  });


  @override
  Widget build(BuildContext context) {
    return Container(child: Column(
      children: [
        Text(txt,style: txtStyle,),
      ],
    )
    );
  }
}
