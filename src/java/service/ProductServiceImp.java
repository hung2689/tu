package service;

import java.sql.SQLException;
import java.util.List;
import model.Product;
import productDAO.IProductDAO;
import productDAO.ProductDAO;

public class ProductServiceImp implements IProductService {

    private IProductDAO dao;

    public ProductServiceImp() {
        dao = new ProductDAO();
    }

    @Override
    public void addProduct(Product product) throws SQLException {
        dao.insertProduct(product);
    }

    @Override
    public Product findProduct(int id) {
        return dao.selectProduct(id);
    }

    @Override
    public List<Product> findAllProduct() {
        return dao.selectAllProducts();
    }

    @Override
    public boolean updateProduct(Product product) throws SQLException {
        return dao.updateProduct(product);
    }

    @Override
    public boolean deleteProduct(int id) throws SQLException {
        return dao.deleteProduct(id);
    }

    @Override
    public int CountProduct() throws SQLException {
        return dao.countAllProduct();
    }

    @Override
    public List<Product> pagingProduct(int index) throws SQLException {
        return dao.pagingProduct(index);
    }

    @Override
    public List<Product> searchProduct(String key) throws SQLException {
        return dao.searchProduct(key);
    }
}
