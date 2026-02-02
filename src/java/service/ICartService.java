/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.util.List;
import model.CartItem;
import model.Product;

/**
 *
 * @author ASUS
 */
public interface ICartService {

    public void addToCart(List<CartItem> cart, Product p, int quantity);

    public void removeToCart(List<CartItem> cart, int id );

    public void updateToCart(List<CartItem> cart, int id, int quantity);
}
