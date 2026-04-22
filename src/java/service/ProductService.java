package service;

import dal.ProductDAO;
import model.Product;
import java.util.List;

public class ProductService {

    private final ProductDAO productDAO;

    public ProductService() {
        this.productDAO = new ProductDAO();
    }

    // ================= BASIC CRUD =================

    public Product findById(int id) {
        return productDAO.findById(id);
    }

    public List<Product> findAll() {
        return productDAO.findAll();
    }

    public List<Product> searchProducts(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return productDAO.findAll();
        }
        return productDAO.search(keyword);
    }

    public List<Product> findByCategory(int categoryId) {
        return productDAO.findByCategory(categoryId);
    }

    public int insert(Product product) {
        return productDAO.insert(product);
    }

    public boolean update(Product product) {
        return productDAO.update(product);
    }

    public boolean delete(int id) {
        return productDAO.delete(id);
    }

    // ================= STATISTICS (FIXED) =================

    public int getTotalProductCount() {
        return productDAO.findAll().size();
    }

    public double getMaxPrice() {
        double max = 0;
        for (Product p : productDAO.findAll()) {
            if (p.getPrice() > max) max = p.getPrice();
        }
        return max;
    }

    public double getMinPrice() {
        List<Product> list = productDAO.findAll();
        if (list.isEmpty()) return 0;
        double min = list.get(0).getPrice();
        for (Product p : list) {
            if (p.getPrice() < min) min = p.getPrice();
        }
        return min;
    }

    public double getAvgPrice() {
        List<Product> list = productDAO.findAll();
        if (list.isEmpty()) return 0;
        double sum = 0;
        for (Product p : list) {
            sum += p.getPrice();
        }
        return sum / list.size();
    }

    public int getTotalSold() {
        int total = 0;
        for (Product p : productDAO.findAll()) {
            total += p.getSold();
        }
        return total;
    }

    public int getTotalStock() {
        int total = 0;
        for (Product p : productDAO.findAll()) {
            total += p.getStock();
        }
        return total;
    }

    public double getTotalValue() {
        double total = 0;
        for (Product p : productDAO.findAll()) {
            total += p.getPrice() * p.getStock();
        }
        return total;
    }
}