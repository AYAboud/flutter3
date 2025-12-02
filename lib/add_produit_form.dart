import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; 
import 'dart:io'; 
// Assurez-vous d'utiliser le bon chemin vers votre modèle
import 'package:mon_atelier_produit/model/produit.dart'; 

// ----------------------------------------------------
// Le Widget du Formulaire
// ----------------------------------------------------

class AddProduitForm extends StatefulWidget {
  // Le constructeur doit accepter une fonction pour l'ajout (image_61a8be.png)
  final Function(Produit) onSubmit;

  const AddProduitForm({
    super.key,
    required this.onSubmit,
  });

  @override
  State<AddProduitForm> createState() => _AddProduitFormState();
}

// ----------------------------------------------------
// L'État du Formulaire
// ----------------------------------------------------

class _AddProduitFormState extends State<AddProduitForm> {
  // Variables d'état (image_61a8be.png)
  final _formKey = GlobalKey<FormState>();
  final _produit = Produit.empty();
  String? _pickedImagePath;
  final ImagePicker _picker = ImagePicker();

  // Méthode de sélection d'image (image_61a8be.png)
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    
    if (pickedFile == null) return; 
    
    setState(() {
      _pickedImagePath = pickedFile.path;
    });
  }

  // Méthode de sauvegarde du produit (image_61a863.png)
  void _saveProduit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      _produit.photo = _pickedImagePath; 
      // Assigner un ID unique basé sur l'heure actuelle
      _produit.id = DateTime.now().millisecondsSinceEpoch.toString(); 

      widget.onSubmit(_produit);
      
      Navigator.pop(context); 
    }
  }
  
  // Méthode de réinitialisation (image_614308.png)
  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _pickedImagePath = null;
      _produit.photo = null; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un produit'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              // Champ Libellé (image_61a863.png)
              TextFormField(
                decoration: const InputDecoration(labelText: 'Libellé'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez saisir le libellé';
                  }
                  return null;
                },
                onSaved: (value) => _produit.libelle = value,
              ),
              
              // Champ Description (image_61a863.png)
              TextFormField(
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez saisir la description';
                  }
                  return null;
                },
                onSaved: (value) => _produit.description = value,
              ),

              // Champ Prix (image_61a863.png)
              TextFormField(
                decoration: const InputDecoration(labelText: 'Prix'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez saisir le prix';
                  }
                  return null;
                },
                onSaved: (value) {
                  _produit.prix = double.tryParse(value ?? '0.0'); 
                },
              ),
              const SizedBox(height: 20),

              // Zone de sélection et aperçu de l'image (image_614308.png)
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).primaryColor),
                    color: Theme.of(context).primaryColorLight,
                    shape: BoxShape.circle,
                    image: _pickedImagePath != null
                        ? DecorationImage(
                            fit: BoxFit.cover,
                            image: FileImage(File(_pickedImagePath!)),
                          )
                        : const DecorationImage(
                            image: AssetImage('assets/images/placeholder.jpg'),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Boutons Réinitialiser et Enregistrer (image_614308.png)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton.icon(
                      onPressed: _resetForm,
                      icon: const Icon(Icons.restore_from_trash_rounded),
                      label: const Text('Réinitialiser'),
                    ),
                    ElevatedButton(
                      onPressed: _saveProduit,
                      child: const Text('Enregistrer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}