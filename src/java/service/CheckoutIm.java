/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import java.util.List;
import model.Order;
import model.OrderDetail;
import orderDao.CheckoutDAO;
 
/**
 *
 * @author ASUS
 */
public class CheckoutIm   implements ICheckoutService{
    CheckoutDAO dao = new CheckoutDAO();
    @Override
     public int checkout(Order order, List<OrderDetail> details){
         return dao.checkout(order, details);
     }
      
}
