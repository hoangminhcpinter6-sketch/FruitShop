 
package service;

 import model.*;
import dal.CategoryDAO;
import java.util.List;

public class CategoryService {
    private CategoryDAO categoryDAO;
    
    public CategoryService() {
        this.categoryDAO = new CategoryDAO();
    }
    
    public Category findById(int id) {
        return categoryDAO.findById(id);
    }
    
    public List<Category> findAll() {
        return categoryDAO.findAll();
    }
    
    public Category findByName(String name) {
        return categoryDAO.findByName(name);
    }
    
    public boolean insert(Category category) {
        return categoryDAO.insert(category);
    }
    
    public boolean update(Category category) {
        return categoryDAO.update(category);
    }
    
    public boolean delete(int id) {
        return categoryDAO.delete(id);
    }
}