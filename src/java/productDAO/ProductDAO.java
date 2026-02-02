package productDAO;

import dao.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import productDAO.IProductDAO;

public class ProductDAO implements IProductDAO {

    private static final String INSERT_PRODUCT
            = "INSERT INTO Product (name, price, description, stock) VALUES (?, ?, ?, ?)";

    private static final String SELECT_PRODUCT_BY_ID
            = "SELECT * FROM Product WHERE id = ?";

    private static final String SELECT_ALL_PRODUCTS
            = "SELECT * FROM Product";

    private static final String UPDATE_PRODUCT
            = "UPDATE Product SET name = ?, price = ?, description = ?, stock = ? ,import_date = ? WHERE id = ?";

    private static final String SOFT_DELETE_PRODUCT
            = "UPDATE Product SET status = 0 WHERE id = ?";
    private static final String COUNT_ALL_PRODUCT
            = "select COUNT(*) from Product where status = 1";
    private static final String OFFSET_SQL
            = "SELECT * FROM Product\n"
            + "WHERE status = 1\n"
            + "ORDER BY id\n"
            + "OFFSET ? ROWS FETCH NEXT 10 ROWS ONLY";
    private static final String SEARCH_KEY_PRODUCT
            = "SELECT * FROM Product WHERE name LIKE ?";

    @Override
    public void insertProduct(Product product) {
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(INSERT_PRODUCT)) {

            ps.setString(1, product.getName());
            ps.setDouble(2, product.getPrice());
            ps.setString(3, product.getDescription());
            ps.setInt(4, product.getStock());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Product selectProduct(int id) {
        Product product = null;

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(SELECT_PRODUCT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                product = mapResultSetToProduct(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }

    @Override
    public List<Product> selectAllProducts() {
        List<Product> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(SELECT_ALL_PRODUCTS); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public boolean updateProduct(Product product) {
        boolean rowUpdated = false;

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(UPDATE_PRODUCT)) {

            ps.setString(1, product.getName());
            ps.setDouble(2, product.getPrice());
            ps.setString(3, product.getDescription());
            ps.setInt(4, product.getStock());
            ps.setTimestamp(5,product.getImportDate());
            ps.setInt(6, product.getId());

            rowUpdated = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowUpdated;
    }

    @Override
    public boolean deleteProduct(int id) {
        boolean rowDeleted = false;

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(SOFT_DELETE_PRODUCT)) {

            ps.setInt(1, id);
            rowDeleted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rowDeleted;
    }

    private Product mapResultSetToProduct(ResultSet rs) throws Exception {
        int id = rs.getInt("id");
        String name = rs.getString("name");
        double price = rs.getDouble("price");
        String description = rs.getString("description");
        int stock = rs.getInt("stock");
        Timestamp importDate = rs.getTimestamp("import_date");

        boolean status = true;
        try {
            status = rs.getBoolean("status");
        } catch (Exception e) {
            // nếu chưa có cột status thì bỏ qua
        }

        return new Product(id, name, price, description, stock, importDate, status);
    }

    @Override
    public int countAllProduct() throws SQLException {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(COUNT_ALL_PRODUCT)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public List<Product> pagingProduct(int index) throws SQLException {
        List<Product> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(OFFSET_SQL)) {

            ps.setInt(1, (index - 1) * 10);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Product> searchProduct(String key) throws SQLException {
        List<Product> list = new ArrayList<>();

        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(SEARCH_KEY_PRODUCT)) {

            ps.setString(1, "%" + key + "%"); // ⭐ QUAN TRỌNG

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToProduct(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public static void main(String[] args) throws SQLException {
        ProductDAO dao = new ProductDAO();
        dao.searchProduct("lap").forEach(System.out::println);
    }

}
