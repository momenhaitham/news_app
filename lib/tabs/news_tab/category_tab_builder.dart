import 'package:flutter/material.dart';
import 'package:news_app/tabs/news_tab/sources_tabs_builder.dart';
import 'package:news_app/utils/news_category.dart';

import '../../models/SourceResponse.dart';

class CategoryTabBuilder extends StatefulWidget {

  List<String>sourcesNames;
  List<Source> sources;
  int selectedIndex;
  String? Search;
  CategoryTabBuilder(this.sourcesNames,this.selectedIndex,this.sources,{this.Search});

  @override
  State<CategoryTabBuilder> createState() => _CategoryTabBuilderState();
}

class _CategoryTabBuilderState extends State<CategoryTabBuilder> {
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return  Column(
      children: [
        SizedBox(height: height*0.01,),
        DefaultTabController(length: widget.sourcesNames.length,
            child: TabBar(
              tabs:widget.sourcesNames.map((s)=>SourcesTabsBuilder(
              isSelected:widget.selectedIndex==widget.sourcesNames.indexOf(s)?true:false,
              txt:s,
              txtStyle:widget.selectedIndex==widget.sourcesNames.indexOf(s)?Theme.of(context).textTheme.headlineLarge!:Theme.of(context).textTheme.headlineMedium!,
            )
            ).toList(),
            labelPadding: EdgeInsets.symmetric(horizontal: width*0.02),
            isScrollable: true,
            dividerColor: Colors.transparent,
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).secondaryHeaderColor,
            onTap: (index){widget.selectedIndex=index;
              setState(() {});
              },
            labelColor: Colors.black,)
        ),
        SizedBox(height: height*0.02,),
        SizedBox(child: NewsCategory(widget.sources[widget.selectedIndex],Search: widget.Search,),height: height*0.80,)
      ],
    );
  }
}
