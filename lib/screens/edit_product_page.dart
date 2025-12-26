import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class EditProductPage extends StatefulWidget {
  // Produit reçu depuis la page précédente ( dans ce cas ProductListPage )
  final Product product;

  // Constructeur de la page
  const EditProductPage({super.key, required this.product});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

// Classe qui contient la logique de la page
class _EditProductPageState extends State<EditProductPage> {
  // Controllers pour contrôler et lire les champs texte
  late TextEditingController nameCtrl;
  late TextEditingController qtyCtrl;
  late TextEditingController priceCtrl;

  // Service utilisé pour modifier le produit dans la base
  final ProductService service = ProductService();

  @override
  void initState() {
    super.initState();

    // Initialisation des controllers avec les valeurs du produit
    // → les champs sont remplis automatiquement
    nameCtrl = TextEditingController(text: widget.product.name);
    qtyCtrl = TextEditingController(text: widget.product.quantity.toString());
    priceCtrl = TextEditingController(text: widget.product.price.toString());
  }

  @override
  void dispose() {
    // Libération de la mémoire des controllers
    nameCtrl.dispose();
    qtyCtrl.dispose();
    priceCtrl.dispose();

    // Nettoyage final du widget
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre en haut de la page
      appBar: AppBar(title: Text('Modifier le produit')),

      // Corps de la page avec marges
      body: Padding(
        padding: EdgeInsets.all(16),

        // Colonne pour afficher les éléments verticalement
        child: Column(
          children: [
            // Champ pour modifier le nom
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: 'Nom'),
            ),

            // Champ pour modifier la quantité
            TextField(
              controller: qtyCtrl,
              decoration: InputDecoration(labelText: 'Quantité'),
              keyboardType: TextInputType.number,
            ),

            // Champ pour modifier le prix
            TextField(
              controller: priceCtrl,
              decoration: InputDecoration(labelText: 'Prix'),
              keyboardType: TextInputType.number,
            ),

            // Espace avant le bouton
            SizedBox(height: 20),

            // Bouton pour enregistrer les modifications
            ElevatedButton(
              child: Text('Enregistrer les modifications'),

              // Action au clic sur le bouton
              onPressed: () async {
                // Création d’un nouveau produit avec les données modifiées
                final updatedProduct = Product(
                  id: widget.product.id, // id obligatoire pour la modification
                  name: nameCtrl.text,
                  quantity: int.parse(qtyCtrl.text),
                  price: double.parse(priceCtrl.text),
                );

                // gestion d'erreur
                try {
                  // Mise à jour du produit dans la base de données
                  await service.updateProduct(updatedProduct);
                  // Message de succès UNIQUEMENT si tout s’est bien passé
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Produit modifié avec succès")),
                  );

                  // Retour à la page précédente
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
