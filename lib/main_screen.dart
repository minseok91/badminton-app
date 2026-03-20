import 'package:flutter/material.dart';
import 'team_building_tab.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _bottomNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text('배드민턴 앱'),
          actions: [
            IconButton(icon: Icon(Icons.search), onPressed: () {}),
            IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
            IconButton(icon: Icon(Icons.message), onPressed: () {}),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: '발견'),
              Tab(text: '추천'),
              Tab(text: '정모'),
              Tab(text: '신규'),
              Tab(text: '팀짜기'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text('발견')),
            Center(child: Text('추천')),
            Center(child: Text('정모')),
            Center(child: Text('신규')),
            TeamBuildingTab(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _bottomNavIndex,
          onTap: (index) {
            setState(() {
              _bottomNavIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: '카테고리'),
            BottomNavigationBarItem(icon: Icon(Icons.group), label: '내모임'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: '프로필'),
          ],
        ),
      ),
    );
  }
}
