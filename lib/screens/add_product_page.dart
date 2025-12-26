import 'package:flutter/material.dart';

// Import du modèle Product (structure des données)
import '../models/product.dart';

// Import du service qui communique avec la base de données
import '../services/product_service.dart';

// Page pour ajouter un nouveau produit
// StatelessWidget car l’état de la page ne change pas
class AddProductPage extends StatelessWidget {
  // Controllers pour récupérer le texte des champs
  final nameCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final priceCtrl = TextEditingController();

  // Service utilisé pour ajouter le produit dans la base
  final ProductService service = ProductService();

  @override
  Widget build(BuildContext context) {
    // Scaffold = structure de base de la page
    return Scaffold(
      // Barre en haut de la page
      appBar: AppBar(title: Text('Ajouter un produit')),

      // Corps de la page avec une marge
      body: Padding(
        padding: EdgeInsets.all(16),

        // Colonne pour aligner les éléments verticalement
        child: Column(
          children: [
            // Champ pour saisir le nom du produit
            TextField(
              controller: nameCtrl, // lié au controller
              decoration: InputDecoration(labelText: 'Nom'),
            ),

            // Champ pour saisir la quantité
            TextField(
              controller: qtyCtrl,
              decoration: InputDecoration(labelText: 'Quantité'),
              keyboardType: TextInputType.number, // clavier numérique
            ),

            // Champ pour saisir le prix
            TextField(
              controller: priceCtrl,
              decoration: InputDecoration(labelText: 'Prix'),
              keyboardType: TextInputType.number, // clavier numérique
            ),

            // Espace entre les champs et le bouton
            SizedBox(height: 20),

            // Bouton pour enregistrer le produit
            ElevatedButton(
              child: Text('Enregistrer'),

              // Action exécutée quand on appuie sur le bouton
              onPressed: () async {
                // Création d’un objet Product avec les données saisies
                final product = Product(
                  name: nameCtrl.text, // texte du champ nom
                  quantity: int.parse(qtyCtrl.text), // texte → int
                  price: double.parse(priceCtrl.text), // texte → double
                );

                try {
                  // Ajout du produit dans la base de données
                  await service.addProduct(product);

                  // Message de succès UNIQUEMENT si tout s’est bien passé
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Produit ajouté avec succès")),
                  );

                  // Ferme la page et revient à la page précédente
                  Navigator.pop(context);
                } catch (e) {
                  // Message d’erreur en cas de problème
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Erreur : $e")));
                }

                
              },
            ),
          ],
        ),
      ),
    );
  }
}
