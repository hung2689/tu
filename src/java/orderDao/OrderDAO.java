/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package orderDao;

import dao.DBConnection;
import model.Order;
import java.sql.*;

public class OrderDAO {

    private static final String INSERT_ORDER
            = "INSERT INTO Orders (user_id, total_price, status) VALUES (?, ?, ?)";
    private static final String SELECT_ORDER
            = "INSERT INTO Orders (user_id, total_price, status) VALUES (?, ?, ?)";

    public int insertOrder(Order order, Connection conn) throws SQLException {
        int orderId = -1;

        PreparedStatement ps = conn.prepareStatement(
                INSERT_ORDER,
                Statement.RETURN_GENERATED_KEYS
        );

        ps.setInt(1, order.getUserId());
        ps.setDouble(2, order.getTotalPrice());
        ps.setString(3, order.getStatus());

        ps.executeUpdate();

        ResultSet rs = ps.getGeneratedKeys();
        if (rs.next()) {
            orderId = rs.getInt(1);
        }

        return orderId;
    }

    public static void main(String[] args) throws SQLException {
        Connection conn = DBConnection.getConnection();
        OrderDAO dao = new OrderDAO();
        dao.insertOrder(new Order(4, 5, "ssf"), conn);
    }
}
