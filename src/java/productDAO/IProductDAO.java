package productDAO;

import java.sql.SQLException;
import java.util.List;
import model.Product;

public interface IProductDAO {

    void insertProduct(Product product) throws SQLException;

    Product selectProduct(int id);

    List<Product> selectAllProducts();

    boolean updateProduct(Product product) throws SQLException;

    boolean deleteProduct(int id) throws SQLException;

    int countAllProduct() throws SQLException;

    List<Product> pagingProduct(int index) throws SQLException;

    public List<Product> searchProduct(String key) throws SQLException;
}
