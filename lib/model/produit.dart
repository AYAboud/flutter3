// Fichier : lib/model/produit.dart

class Produit {
  // Propriétés de la classe
  String? id;
  String? libelle;
  String? description;
  double? prix;
  String? photo;

  // 1. Constructeur principal (nécessite tous les arguments)
  Produit({
    this.id,
    this.libelle,
    this.description,
    this.prix,
    this.photo,
  });

  // 2. Constructeur nommé pour créer un Produit vide/par défaut
  // Utile pour l'initialisation ou lors de la création d'un nouveau produit sans données initiales.
  Produit.empty({
    this.id = '',
    this.libelle = '',
    this.description = '',
    this.prix = 0.0, // Utiliser 0.0 pour un double
    this.photo = '',
  });

  // Vous pourriez ajouter d'autres méthodes ici, comme :
  // * fromMap (pour convertir des données JSON/Base de données en objet Produit)
  // * toMap (pour convertir l'objet Produit en données JSON/Base de données)
}