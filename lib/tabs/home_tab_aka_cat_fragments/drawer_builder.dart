import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../../app_provider/provider.dart';

class DrawerBuilder extends StatefulWidget {
  @override
  State<DrawerBuilder> createState() => _DrawerBuilderState();
}

class _DrawerBuilderState extends State<DrawerBuilder> {
  List<String> languages = [
    'arabic',
    'english',
  ];

  List<String> appThemes = [
    'light',
    'dark',
  ];

  String? selectedValue1;

  String? selectedValue2;

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    var providor= Provider.of<AppProvider>(context);

      return Drawer(
        shadowColor: Theme.of(context).secondaryHeaderColor,
      backgroundColor: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: height*0.3,width: double.infinity,
          child: Center(child: Text("News App",style: AppStyles.bold22black),),
            color: Colors.white,
          ),
          SizedBox(height: height*0.02,),
          Row(
            children: [
            SizedBox(width: width*0.03,),
            Icon(Icons.home,color: Colors.grey,),
            SizedBox(width: width*0.03,),
            Text("Go to Home",style: AppStyles.bold22white,).tr()
          ],),
          SizedBox(height: height*0.02,),
          Divider(color: Colors.white,indent: width*0.1,endIndent:width*0.1 ,thickness: 2,),
          SizedBox(height: height*0.02,),
          Container(
            child: Text("theme",style: AppStyles.bold22white).tr(),
            margin: EdgeInsets.only(left: width*0.02,right:width*0.02, ),
          ),
          SizedBox(height: height*0.01,),
          Container(
            child:DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              hint: providor.currentTheme==ThemeMode.light?Text("light").tr():
              Text("dark").tr() ,
              isExpanded: true,
              items: appThemes
                  .map((String item) => DropdownMenuItem<String>(
                value: item,
                child: Text(
                    item,

                ).tr(),
              ))
                  .toList(),
              value: selectedValue2,
              onChanged: (String? value) {
                selectedValue2 = value;
                if(selectedValue2==appThemes[0])
                {
                  providor.changeTheme("light");
                  providor.WriteThemeMode("light");
                }
                else if(selectedValue2==appThemes[1])
                {
                  providor.changeTheme("dark");
                  providor.WriteThemeMode("dark");
                }
                setState(() {});
              },
              buttonStyleData: const ButtonStyleData(
                padding: EdgeInsets.symmetric(horizontal: 16),
                height: 40,
                width: 140,
              ),
              menuItemStyleData: const MenuItemStyleData(
                height: 40,
              ),
            ),
          ),
            decoration: BoxDecoration(border: Border.all(width: 2),
                borderRadius: BorderRadius.circular(12),color: Colors.white),
            width: double.infinity,
            height: height*0.07,
            margin: EdgeInsets.symmetric(horizontal: 12),
          ),
          SizedBox(height: height*0.02,),
          Divider(color: Colors.white,indent: width*0.1,endIndent:width*0.1 ,thickness: 1.5,),
          SizedBox(height: height*0.02,),
          Container(
            child: Text("language",style: AppStyles.bold22white).tr(),
            margin: EdgeInsets.only(left: width*0.02,right:width*0.02, ),
          ),
          SizedBox(height: height*0.01,),
          Container(
            child:DropdownButtonHideUnderline(
              child: DropdownButton2<String>(
                isExpanded: true,
                hint: providor.CurrentLocal=="ar"?Text("arabic").tr():
                Text("english").tr()
                ,
                items: languages
                    .map((String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                      item,

                  ).tr(),
                ))
                    .toList(),
                value: selectedValue1,
                onChanged: (String? valuee) {
                  selectedValue1 = valuee;
                  if(selectedValue1==languages[0])
                  {
                    providor.ChangeLanguage(context,"ar");
                    providor.WriteLocal("ar");
                  }
                  else if(selectedValue1==languages[1])
                  {
                    providor.ChangeLanguage(context,"en");
                    providor.WriteLocal("en");
                  }
                  setState(() {

                  });
                },
                buttonStyleData: const ButtonStyleData(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  height: 40,
                  width: 140,
                ),
                menuItemStyleData: const MenuItemStyleData(
                  height: 40,
                ),
              ),
            ),
            decoration: BoxDecoration(border: Border.all(width: 2),
                borderRadius: BorderRadius.circular(12),color: Colors.white),
            width: double.infinity,
            height: height*0.07,
            margin: EdgeInsets.symmetric(horizontal: 12),
          )
        ],
      ),
    );
  }
}
//providor.WriteThemeMode("light");
//providor.WriteThemeMode("dark");