import 'package:flutter/material.dart';
import 'package:flutter_application_1/apiservice.dart';
import 'package:flutter_application_1/models/demande.dart';

class DemandesScreen extends StatefulWidget {
  final int clientId;

  const DemandesScreen({super.key, required this.clientId});

  @override
  State<DemandesScreen> createState() => _DemandesScreenState();
}

class _DemandesScreenState extends State<DemandesScreen> {
  bool _acceptee = false;
  late Future<List<Demande>> _futureDemandes;

  @override
  void initState() {
    super.initState();
    _futureDemandes = ApiService.getDemandes(widget.clientId);
  }

  List<Demande> _afficher(List<Demande> liste) => _acceptee
      ? liste.where((d) => d.statut.toLowerCase() == "Acceptée").toList()
      : liste;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes demandes"),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text("Afficher uniquement les demandes acceptées"),
            value: _acceptee,
            onChanged: (valeur) {
              setState(() {
                _acceptee = valeur;
              });
            },
          ),
          Expanded(
            child: FutureBuilder<List<Demande>>(
              future: _futureDemandes,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off, size: 64),
                        const Text("Erreur lors du chargement des demandes"),
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              _futureDemandes =
                                  ApiService.getDemandes(widget.clientId);
                            });
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text("Réessayer"),
                        ),
                      ],
                    ),
                  );
                }

                final demandes = _afficher(snapshot.data ?? []);

                if (demandes.isEmpty) {
                  return const Center(
                    child: Text("Aucune demande à afficher"),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: demandes.length,
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 600,
                    mainAxisExtent: 190,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final demande = demandes[index];

                    return Card(
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.build, size: 35),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    demande.typeIntervention,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text("Description : ${demande.description}"),
                            Text("Localisation : ${demande.localisation}"),
                            Text("Priorité : ${demande.priorite}"),
                            Text("Statut : ${demande.statut}"),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}