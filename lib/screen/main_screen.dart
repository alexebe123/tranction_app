import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tranction_app/Notifiers/api_service.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static const String routeName = 'main';
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    Center(child: Text("Account Page", style: TextStyle(fontSize: 24))),
    Center(child: Text("Transactions Page", style: TextStyle(fontSize: 24))),
    Center(child: Text("List Facture Page", style: TextStyle(fontSize: 24))),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.red,
              border: Border(
                right: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
            ),
            child: NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: (int index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.account_circle),
                  label: Text("Account"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.money),
                  label: Text("Transactions"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.list),
                  label: Text("List Factures"),
                ),
              ],
            ),
          ),

          // الصفحة تتبدل هنا
          Expanded(child: IndexedStack(index: selectedIndex, children: pages)),
        ],
      ),
    );
  }
}
