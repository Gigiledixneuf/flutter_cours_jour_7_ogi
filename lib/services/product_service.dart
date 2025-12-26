// Import de la base de données de l’application
import 'package:jour6/database/stock_database.dart';
import 'package:jour6/models/product.dart';

// Cette classe sert d'intermédiaire entre l'interface (UI)
// et la base de données
class ProductService {

  // On récupère une instance unique de la base de données
  // (singleton)
  final _db = StockDatabase.instance;

  // =======================
  // AJOUTER UN PRODUIT
  // =======================
  // Cette méthode reçoit un produit
  // et l’enregistre dans la base de données
  Future<void> addProduct(Product product) async {
    await _db.insertProduct(product);
  }

  // =======================
  // RÉCUPÉRER LES PRODUITS
  // =======================
  // Cette méthode récupère tous les produits
  // depuis la base de données
  // et les retourne sous forme de liste
  Future<List<Product>> getProducts() async {
    return await _db.getProducts();
  }

  // =======================
  // MODIFIER UN PRODUIT
  // =======================
  // Cette méthode met à jour un produit existant
  // dans la base de données
  Future<void> updateProduct(Product product) async {
    await _db.updateProduct(product);
  }

  // =======================
  // SUPPRIMER UN PRODUIT
  // =======================
  // Cette méthode supprime un produit
  // en utilisant son identifiant (id)
  Future<void> deleteProduct(int id) async {
    await _db.deleteProduct(id);
  }
}
