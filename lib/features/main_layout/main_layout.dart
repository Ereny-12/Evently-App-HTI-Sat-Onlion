import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:evently_app/core/routes_manager.dart';
import 'package:evently_app/features/main_layout/favourite/favourite.dart';
import 'package:evently_app/features/main_layout/home/home_tab.dart';
import 'package:evently_app/features/main_layout/map/maps.dart';
import 'package:evently_app/features/main_layout/profile/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
    int selectedIndexTab = 0;
  List<Widget> tabs =[
    HomeTab(),
    Maps(),
    Favourite(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      floatingActionButton:_buildFap(),
       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
       body:tabs[selectedIndexTab] ,
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }



  Widget _buildBottomNavBar(){
    return BottomAppBar(
      notchMargin: 6,
      child: BottomNavigationBar(
        currentIndex: selectedIndexTab,
        onTap:_onTap,
        items: [
          BottomNavigationBarItem(
            icon:Icon(selectedIndexTab == 0 ?Icons.home_filled:
            Icons.home_outlined) ,label:AppLocalizations.of(context)!.home  ,
          ),
          BottomNavigationBarItem(
            icon:Icon(selectedIndexTab == 1 ? Icons.location_on:
            Icons.location_on_outlined) ,label:AppLocalizations.of(context)!.map ,
          ),
          BottomNavigationBarItem(
            icon:Icon(selectedIndexTab == 2 ? Icons.favorite:
            Icons.favorite_border_outlined) ,label:AppLocalizations.of(context)!.favourite ,
          ),
          BottomNavigationBarItem(
            icon:Icon(selectedIndexTab == 3 ?Icons.person:
            Icons.person_2_outlined) ,label:AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
    );
  }

  Widget _buildFap(){
   return FloatingActionButton(

      onPressed: () {
     Navigator.pushNamed(context, RoutesManager.createEvent);
      },
      child: Icon(Icons.add),

    );
  }



  void _onTap(int newIndex) {
      setState(() {
        selectedIndexTab = newIndex;
      });
    }
  }


