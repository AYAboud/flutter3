import 'package:flutter/material.dart';
// NOTE: Ajoutez cette dépendance dans pubspec.yaml
import 'package:flutter_slidable/flutter_slidable.dart'; 
import 'package:mon_atelier_produit/model/produit.dart';
import 'package:mon_atelier_produit/add_produit_form.dart';
import 'package:mon_atelier_produit/produit_details.dart'; 
import 'dart:io'; // Nécessaire pour FileImage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atelier Produits',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProduitListScreen(),
    );
  }
}

class ProduitListScreen extends StatefulWidget {
  const ProduitListScreen({super.key});

  @override
  State<ProduitListScreen> createState() => _ProduitListScreenState();
}

class _ProduitListScreenState extends State<ProduitListScreen> {
  // Liste des produits (Tâche 2)
  // Utilisation d'une liste de Listes pour simuler le statut de sélection (image_613fe3.png)
  final List<List<dynamic>> _produitListWithSelection = [
    // [Produit, isSelected]
    [Produit(id: 'p1', libelle: 'Écran 4K', photo: 'assets/images/default.jpg', prix: 350.0), false],
    [Produit(id: 'p2', libelle: 'Clavier Mécanique', photo: 'assets/images/default.jpg', prix: 99.0), false],
  ];

  // Fonction pour ajouter un produit (image_613fe3.png - saveProduit)
  void _saveProduit(Produit newProduit) {
    setState(() {
      _produitListWithSelection.add([newProduit, false]);
    });
  }

  // Fonction pour supprimer un produit
  void _deleteProduit(int index) {
    setState(() {
      _produitListWithSelection.removeAt(index);
    });
  }

  // Fonction pour naviguer vers le formulaire d'ajout/modification
  void _showAddEditForm(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => AddProduitForm(
          onSubmit: _saveProduit,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Produits'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddEditForm(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _produitListWithSelection.length,
        itemBuilder: (ctx, index) {
          final produit = _produitListWithSelection[index][0] as Produit;
          final isSelected = _produitListWithSelection[index][1] as bool;
          
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            // Utilisation de Slidable pour les actions de glissement (image_613fe3.png)
            child: Slidable(
              key: ValueKey(produit.id),
              endActionPane: ActionPane(
                motion: const ScrollMotion(),
                children: [
                  SlidableAction(
                    onPressed: (context) => _deleteProduit(index),
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    icon: Icons.delete,
                    label: 'Supprimer',
                  ),
                ],
              ),
              child: InkWell(
                // Tâche 5 : Afficher les détails au tap (image_613fe3.png)
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProduitDetails(produit: produit),
                    ),
                  );
                },
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.yellow.withOpacity(0.5) : null,
                    border: Border.all(color: Colors.grey.shade300)
                  ),
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      // Checkbox (image_613fbe.png)
                      Checkbox(
                        value: isSelected,
                        onChanged: (newValue) {
                          setState(() {
                            _produitListWithSelection[index][1] = newValue ?? false;
                          });
                        },
                      ),
                      const SizedBox(width: 10),
                      
                      // Photo (Tâche 4)
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black12)
                        ),
                        child: ClipOval(
                          child: (produit.photo != null && produit.photo!.isNotEmpty)
                              ? Image.file(
                                  File(produit.photo!),
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                )
                              // Ceci est un placeholder, à remplacer par une image d'asset si non disponible
                              : const Icon(Icons.inventory, size: 30),
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Nom (Tâche 4)
                      Text(
                        produit.libelle ?? 'Produit sans nom',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}