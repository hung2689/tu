/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package orderDao;

 import dao.DBConnection;
import model.Order;
import model.OrderDetail;
import java.sql.Connection;
import java.util.List;

public class CheckoutDAO  {

    public int checkout(Order order, List<OrderDetail> details) {

        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);  

            OrderDAO orderDAO = new OrderDAO();
            OrderDetailDAO detailDAO = new OrderDetailDAO();

             int orderId = orderDAO.insertOrder(order, conn);
            if (orderId == -1) {
                conn.rollback();
                return -1;
            }

             for (OrderDetail d : details) {
                d.setOrderId(orderId);
                detailDAO.insertOrderDetail(d, conn);
            }

            conn.commit();  
            return orderId;

        } catch (Exception e) {
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
            return -1;

        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
