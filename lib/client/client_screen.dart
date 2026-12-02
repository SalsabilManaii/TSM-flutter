import 'package:flutter/material.dart';
import 'package:flutter_application_1/client/demande_declare.dart';
import 'package:flutter_application_1/technicien/technicien.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Catalogue",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ClientScreen(clientId: 19), // placeholder
    );
  }
}

class ClientScreen extends StatelessWidget {
  final int clientId;

  const ClientScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.build),
            SizedBox(width: 10),
            Expanded(
              child: Text("Tunisia Smart Maintenance",style: TextStyle(fontSize: 17),),
            ),
          ],
        ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications),
        ),
      ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("Bienvenue dans votre espace client.",style: TextStyle(fontSize: 15, color: Colors.grey),),

          const SizedBox(height: 25),

          Card(
            elevation: 4,
            color: Colors.blue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.home_repair_service, size: 38),
                  const SizedBox(height: 20),
                  const Text("Un problème technique ?",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: Colors.redAccent,),
                  ),
                  const SizedBox(height: 8),
                  const Text("Déclarez votre panne facilement. ",style: TextStyle(fontSize: 14,),
                    ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text("Accès rapide",style: TextStyle(fontSize: 21,fontWeight: FontWeight.bold,),
          ),

          const SizedBox(height: 15),

          ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DemandeScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text("Déclarer une panne"),
                  ),

          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Technicien(technicienId: 1),
                ),
              );
            },
            icon: const Icon(Icons.engineering),
            label: const Text("Espace technicien"),
          ),
        ],
      ),
    );
  }
}
