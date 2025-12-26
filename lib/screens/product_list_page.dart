import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import 'add_product_page.dart';
import 'edit_product_page.dart';


class ProductListPage extends StatefulWidget {

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

// Classe qui gère l’état de la page
class _ProductListPageState extends State<ProductListPage> {

  // Service utilisé pour accéder à la base de données
  final ProductService service = ProductService();

  // Liste des produits affichés à l’écran ( Liste vide au départ )
  List<Product> products = [];

  @override
  void initState() {
    super.initState();

    // Chargement des produits dès l’ouverture de la page
    loadProducts();
  }

  // Fonction qui récupère les produits depuis la base
  Future<void> loadProducts() async {

    // Appel au service pour récupérer les produits
    final data = await service.getProducts();

    // Mise à jour de la liste et rafraîchissement de l’écran
    setState(() {
      products = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Structure principale de la page
    return Scaffold(

      // Barre en haut de la page
      appBar: AppBar(title: Text('Gestion de stock')),

      // Corps de la page : liste des produits
      body: ListView.builder(

        // Nombre d’éléments dans la liste
        itemCount: products.length,

        // Construction de chaque élément de la liste
        itemBuilder: (context, index) {

          // Produit actuel
          final product = products[index];

          return ListTile(

            // Nom du produit (titre)
            title: Text(product.name),

            // Détails du produit (quantité et prix)
            subtitle: Text(
              'Qté: ${product.quantity} | Prix: ${product.price}',
            ),

            // Action quand on clique sur le produit
            onTap: () async {

              // Ouverture de la page de modification
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProductPage(product: product),
                ),
              );

              // Recharger la liste après modification
              loadProducts();
            },

            // Bouton de suppression (icône poubelle)
            trailing: IconButton(
              icon: Icon(Icons.delete),

              // Action quand on clique sur la poubelle
              onPressed: () async {

                try {
                // Suppression du produit par son id
                await service.deleteProduct(product.id!);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Produit supprimé')),
                );

                } catch (e) {
                  // Message d’erreur en cas de problème
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Erreur : $e")));
                }

                // Recharger la liste après suppression
                loadProducts();
              },
            ),
          );
        },
      ),

      // Bouton flottant pour ajouter un produit
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),

        // Action au clic sur le bouton +
        onPressed: () async {

          // Ouverture de la page d’ajout de produit
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddProductPage()),
          );

          // Recharger la liste après ajout
          loadProducts();
        },
      ),
    );
  }
}
