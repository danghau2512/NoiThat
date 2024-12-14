package com.baya.baya_project.Model;

import java.util.*;

public class Cart {

    private Map<String, CartItem> carts;

    public Cart() {
        carts = new HashMap<>();
    }

    public void addCartItem(Product p, int quantity) {
        if (carts.containsKey(p.getProductID())) {
            CartItem item = carts.get(p.getProductID());
            item.setQuantity(item.getQuantity() + quantity);
        } else {
            CartItem newItem = new CartItem(p.getProductID(), p.getName(), p.getPrice(),
                    p.getDiscountDefault(), p.getThumbnail(), quantity);
            carts.put(p.getProductID(), newItem);
        }
    }

    public void updateQuantity(String productId, int quantity) {
        if (carts != null && carts.containsKey(productId)) {
            CartItem item = carts.get(productId);
            item.setQuantity(quantity);
        }
    }

    public void removeCartItem(String productId) {
        if (carts != null && carts.containsKey(productId)) {
            carts.remove(productId);
        }
    }

    public int totalPriceCart() {
        return carts.values().stream()
                .mapToInt(CartItem::totalPriceCartItem)
                .sum();
    }

    public int totalPriceCartAddFee() {
        return totalPriceCart() + 10000;
    }

    public List<CartItem> getAllCartItems() {
        return new ArrayList<>(carts.values());
    }

    public int cartSize() {
        return carts.size();
    }

    public void clearCart() {
        carts.clear();
    }

    public Map<String, CartItem> getCarts() {
        return carts;
    }
}

