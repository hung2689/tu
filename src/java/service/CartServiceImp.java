package service;

import java.util.List;
import model.CartItem;
import model.Product;

public class CartServiceImp implements ICartService {

    @Override
    public void addToCart(List<CartItem> cart, Product p, int quantity) {
        for (CartItem item : cart) {
            if (item.getProduct().getId() == p.getId()) {
                item.setQuantity(item.getQuantity() + quantity);
                return;
            }
        }
        cart.add(new CartItem(p, quantity));
    }

    @Override
    public void removeToCart(List<CartItem> cart, int id) {
        cart.removeIf(e -> e.getProduct().getId() == id);
    }

    @Override
    public void updateToCart(List<CartItem> cart, int id, int quantity) {
        for (CartItem item : cart) {
            if (item.getProduct().getId() == id) {
                item.setQuantity(quantity);
            }
        }
    }

}
