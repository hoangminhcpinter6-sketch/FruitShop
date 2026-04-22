 
package service;
import java.util.List;
import dal.UserDAO;
import model.User;
 
public class UserService {

    private final UserDAO userDAO = new UserDAO();

    public User authenticate(String username, String password) {
        return userDAO.authenticate(username, password);
    }

    public boolean register(User user) {

        if (userDAO.getByUsername(user.getUsername()) != null) return false;
        if (userDAO.getByEmail(user.getEmail()) != null) return false;

        if (user.getRole() == null) user.setRole("customer");
        if (user.getStatus() == null) user.setStatus("active");

        return userDAO.register(user);
    }

    public User findById(int id) {
        return userDAO.getById(id);
    }

    public User findByUsername(String username) {
        return userDAO.getByUsername(username);
    }

    public List<User> findAll() {
        return userDAO.getAll();
    }

    public boolean update(User user) {
        return userDAO.update(user);
    }

    public boolean updatePassword(int userId, String newPassword) {
        return userDAO.updatePassword(userId, newPassword);
    }

    public boolean delete(int id) {
        return userDAO.delete(id);
    }

    

    public boolean changeUserStatus(int userId, String newStatus) {
        User user = findById(userId);
        if (user == null) return false;
        user.setStatus(newStatus);
        return update(user);
    }

    public boolean changeUserRole(int userId, String newRole) {
        User user = findById(userId);
        if (user == null) return false;
        user.setRole(newRole);
        return update(user);
    }
}