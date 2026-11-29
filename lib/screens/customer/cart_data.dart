
class CartItem {
  String name;
  String image;
  String size;
  String milk;
  String sugar;
  int price;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.size,
    required this.milk,
    required this.sugar,
    required this.price,
    required this.quantity,
  });

  int get total => price * quantity;
}

class CartData {
  static List<CartItem> items = [];
static int couponDiscount = 0;

  static void addItem(CartItem newItem) {
    for (var item in items) {
      if (item.name == newItem.name &&
          item.size == newItem.size &&
          item.milk == newItem.milk &&
          item.sugar == newItem.sugar) {
        item.quantity += newItem.quantity;
        return;
      }
    }

    items.add(newItem);
  }

  static void removeItem(CartItem item) {
    items.remove(item);
  }

  static int get itemCount => items.length;

  static int get subtotal {
    int total = 0;

    for (var item in items) {
      total += item.total;
    }

    return total;
  }
}
