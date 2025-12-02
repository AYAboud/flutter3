import 'package:flutter/material.dart';
import 'dart:io';
// Assurez-vous d'utiliser le bon chemin vers votre modèle
import 'package:mon_atelier_produit/model/produit.dart'; 

class ProduitDetails extends StatelessWidget {
  final Produit produit;

  const ProduitDetails({
    super.key,
    required this.produit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          produit.libelle!,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Affichage de l'image (image_6142e4.png)
              if (produit.photo != null && produit.photo!.isNotEmpty)
                Image.file(
                  File(produit.photo!),
                  height: 160,
                  width: 160,
                  fit: BoxFit.cover,
                ),
              const SizedBox(height: 16),
              
              // Affichage du Prix
              Text(
                'Prix: \$${produit.prix?.toStringAsFixed(2) ?? '0.00'}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              
              // Affichage de la Description
              Text(
                'Description: ${produit.description ?? 'Non disponible'}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}