package service;







import java.util.ArrayList;



import java.util.List;







import dal.CartDAO;



import dal.OrderDAO;



import model.*;







public class CartService {







    private CartDAO cartDAO = new CartDAO();



    private OrderDAO orderDAO = new OrderDAO();



    private ProductService productService = new ProductService();







    // ================== GET CART ==================



    public Cart getCart(int userId) {



        return cartDAO.getOrCreate(userId); // ✅ fix null



    }







    // ================== GET ITEMS ==================



    public List<CartItem> getItems(int userId) {



        Cart cart = getCart(userId);



        return (cart != null) ? cart.getCartItems() : new ArrayList<>(); // ✅ không trả null



    }







    // ================== ADD ==================



    public boolean add(int userId, int productId, int quantity) {







        if (quantity <= 0) return false; // ✅ validate







        return cartDAO.addToCart(userId, productId, quantity);



    }







    // ================== UPDATE ==================



    public boolean update(int userId, int productId, int quantity) {







        if (quantity <= 0) return false;







        Cart cart = getCart(userId);







        return cartDAO.updateQuantity(cart.getId(), productId, quantity);



    }







    // ================== REMOVE ==================



    public boolean remove(int userId, int productId) {







        Cart cart = getCart(userId);







        return cartDAO.removeItem(cart.getId(), productId);



    }







    // ================== CHECKOUT ==================



    public int checkout(int userId, String address, String payment) {







        Cart cart = getCart(userId);







        if (cart == null || cart.getCartItems().isEmpty()) {



            return -1; // cart rỗng



        }







        try {



            // tạo order



            Order o = new Order();







            User u = new User();



            u.setId(userId);







            o.setUser(u);



            o.setTotal(cart.getTotalAmount());



            o.setAddress(address);
            o.setPayment(payment);
            o.setStatus("Pending");
            o.setNote("");
            int orderId = orderDAO.create(o);

            if (orderId == -1) return -1;

            // 👉 TODO: nếu có OrderDetail thì insert ở đây

            // clear cart

            for (CartItem item : cart.getCartItems()) {
 cartDAO.removeItem(cart.getId(), item.getProduct().getId());

            }

            return orderId;

        } catch (Exception e) {
     e.printStackTrace();
        }
   return -1;
    }
}