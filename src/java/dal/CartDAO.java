package dal;







import model.*;



import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO extends DBContext {

    // ================== GET CART ==================



    public Cart getCartByUserId(int userId) {



        String sql = "SELECT * FROM Cart WHERE user_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, userId);



            ResultSet rs = ps.executeQuery();







            if (rs.next()) {



                Cart c = new Cart();







                c.setId(rs.getInt("id"));



                c.setTotalAmount(rs.getDouble("total_amount"));







                User u = new User();



                u.setId(userId);



                c.setUser(u);







                c.setCartItems(getCartItems(c.getId()));







                return c;



            }







        } catch (Exception e) {



            e.printStackTrace();



        }







        return null;



    }







    // ================== CREATE CART ==================



    public Cart createCart(int userId) {



        String sql = "INSERT INTO Cart(user_id, total_amount) VALUES(?, 0)";







        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {







            ps.setInt(1, userId);



            int check = ps.executeUpdate();







            if (check > 0) {



                ResultSet rs = ps.getGeneratedKeys();







                if (rs.next()) {



                    Cart c = new Cart();



                    c.setId(rs.getInt(1));



                    c.setTotalAmount(0);







                    User u = new User();



                    u.setId(userId);



                    c.setUser(u);







                    return c;



                }



            }







        } catch (Exception e) {



            e.printStackTrace();



        }







        return null;



    }







    // ================== GET OR CREATE ==================



    public Cart getOrCreate(int userId) {



        Cart c = getCartByUserId(userId);



        if (c == null) {



            c = createCart(userId);



        }



        return c;



    }







    // ================== GET CART ITEMS ==================



    public List<CartItem> getCartItems(int cartId) {



        List<CartItem> list = new ArrayList<>();



        String sql = "SELECT * FROM CartItem WHERE cart_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, cartId);



            ResultSet rs = ps.executeQuery();







            while (rs.next()) {



                CartItem ci = new CartItem();







                ci.setId(rs.getInt("id"));



                ci.setCartId(cartId);



                // Load product and set it
                ProductDAO pdao = new ProductDAO();
                Product product = pdao.findById(rs.getInt("product_id"));
                ci.setProduct(product);



                ci.setQuantity(rs.getInt("quantity"));



                ci.setUnitPrice(rs.getDouble("unit_price"));



                ci.setDiscountAmount(rs.getDouble("discount_amount"));







                ci.recalc(); // tính subtotal







                list.add(ci);



            }







        } catch (Exception e) {



            e.printStackTrace();



        }







        return list;



    }







    // ================== GET ITEM ==================



    public CartItem getItem(int cartId, int productId) {



        String sql = "SELECT * FROM CartItem WHERE cart_id = ? AND product_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, cartId);



            ps.setInt(2, productId);







            ResultSet rs = ps.executeQuery();







            if (rs.next()) {



                CartItem ci = new CartItem();







                ci.setId(rs.getInt("id"));



                ci.setCartId(cartId);



                // Load product and set it
                ProductDAO pdao = new ProductDAO();
                Product product = pdao.findById(productId);
                ci.setProduct(product);



                ci.setQuantity(rs.getInt("quantity"));



                ci.setUnitPrice(rs.getDouble("unit_price"));



                ci.setDiscountAmount(rs.getDouble("discount_amount"));







                ci.recalc();







                return ci;



            }







        } catch (Exception e) {



            e.printStackTrace();



        }







        return null;



    }







    // ================== ADD TO CART ==================



    public boolean addToCart(int userId, int productId, int quantity) {







        Cart cart = getOrCreate(userId);







        CartItem existing = getItem(cart.getId(), productId);







        try {



            if (existing != null) {



                // đã có → tăng số lượng



                boolean ok = updateQuantity(cart.getId(), productId, existing.getQuantity() + quantity);



                updateCartTotal(cart.getId());



                return ok;



            } else {



                // chưa có → insert mới



                ProductDAO pdao = new ProductDAO();



                Product p = pdao.findById(productId);







                if (p == null) return false;







                String sql = "INSERT INTO CartItem(cart_id, product_id, quantity, unit_price, discount_amount) VALUES(?,?,?,?,?)";







                try (PreparedStatement ps = connection.prepareStatement(sql)) {







                    ps.setInt(1, cart.getId());



                    ps.setInt(2, productId);



                    ps.setInt(3, quantity);



                    ps.setDouble(4, p.getPrice());



                    ps.setDouble(5, p.getDiscount());







                    boolean ok = ps.executeUpdate() > 0;







                    updateCartTotal(cart.getId());







                    return ok;



                }



            }







        } catch (Exception e) {



            e.printStackTrace();



        }







        return false;



    }







    // ================== UPDATE QUANTITY ==================



    public boolean updateQuantity(int cartId, int productId, int quantity) {







        String sql = "UPDATE CartItem SET quantity = ? WHERE cart_id = ? AND product_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, quantity);



            ps.setInt(2, cartId);



            ps.setInt(3, productId);







            boolean ok = ps.executeUpdate() > 0;







            updateCartTotal(cartId);







            return ok;







        } catch (Exception e) {



            e.printStackTrace();



        }







        return false;



    }







    // ================== REMOVE ITEM ==================



    public boolean removeItem(int cartId, int productId) {







        String sql = "DELETE FROM CartItem WHERE cart_id = ? AND product_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, cartId);



            ps.setInt(2, productId);







            boolean ok = ps.executeUpdate() > 0;







            updateCartTotal(cartId);







            return ok;







        } catch (Exception e) {



            e.printStackTrace();



        }







        return false;



    }







    // ================== UPDATE TOTAL ==================



    public void updateCartTotal(int cartId) {







        String sql = "SELECT SUM(quantity * (unit_price - discount_amount)) FROM CartItem WHERE cart_id = ?";







        try (PreparedStatement ps = connection.prepareStatement(sql)) {







            ps.setInt(1, cartId);



            ResultSet rs = ps.executeQuery();







            double total = 0;







            if (rs.next()) {



                total = rs.getDouble(1);



            }







            String update = "UPDATE Cart SET total_amount = ? WHERE id = ?";







            try (PreparedStatement ps2 = connection.prepareStatement(update)) {



                ps2.setDouble(1, total);



                ps2.setInt(2, cartId);



                ps2.executeUpdate();



            }







        } catch (Exception e) {



            e.printStackTrace();



    }
    }
    // ================== CLEAR CART ==================

    
    public void clearCart(int cartId) {
        String sql = "DELETE FROM CartItem WHERE cart_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            ps.executeUpdate();
            updateCartTotal(cartId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}