package service;

import java.sql.SQLException;
import java.util.List;
import model.Product;

public interface IProductService {

    void addProduct(Product product) throws SQLException;

    Product findProduct(int id);

    List<Product> findAllProduct();

    boolean updateProduct(Product product) throws SQLException;

    boolean deleteProduct(int id) throws SQLException;

    int CountProduct() throws SQLException;

    List<Product> pagingProduct(int index) throws SQLException;
     public List<Product> searchProduct(String key) throws SQLException;
}
