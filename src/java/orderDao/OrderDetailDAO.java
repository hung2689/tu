/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package orderDao;

import model.OrderDetail;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class OrderDetailDAO {

    private static final String INSERT_DETAIL =
        "INSERT INTO OrderDetails (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";

    public void insertOrderDetail(OrderDetail detail, Connection conn) throws SQLException {

        PreparedStatement ps = conn.prepareStatement(INSERT_DETAIL);

        ps.setInt(1, detail.getOrderId());
        ps.setInt(2, detail.getProductId());
        ps.setInt(3, detail.getQuantity());
        ps.setDouble(4, detail.getPrice());

        ps.executeUpdate();
    }
}