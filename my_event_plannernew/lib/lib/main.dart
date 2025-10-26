import 'package:flutter/material.dart';
import 'pages/event_list_page.dart';
import 'pages/add_event_page.dart';
import 'pages/media_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Event Planner',
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
      home: const EventPlannerHome(),
    );
  }
}

class EventPlannerHome extends StatelessWidget {
  const EventPlannerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(
                "My Event Planner",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              bottom: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.event), text: "Event"),
                  Tab(icon: Icon(Icons.add_circle), text: "Tambah"),
                  Tab(icon: Icon(Icons.camera_alt), text: "Media"),
                ],
              ),
            ),
            body: const TabBarView(
              children: [EventListPage(), AddEventPage(), MediaPage()],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                DefaultTabController.of(context).animateTo(1);
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
