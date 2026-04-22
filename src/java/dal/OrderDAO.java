package dal;



import model.*;

import java.sql.*;

import java.util.ArrayList;

import java.util.List;



public class OrderDAO extends DBContext {



    // ================== GET BY ID ==================

    public Order getById(int id) {

        String sql = "SELECT * FROM Orders WHERE id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();



            if (rs.next()) {

                Order o = new Order();

                o.setId(rs.getInt("id"));

                o.setTotal(rs.getDouble("total"));

                o.setAddress(rs.getString("address"));

                o.setPayment(rs.getString("payment"));

                o.setStatus(rs.getString("status"));

                o.setNote(rs.getString("note"));



                // set user

                User u = new User();

                u.setId(rs.getInt("user_id"));

                o.setUser(u);



                return o;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return null;

    }



    // ================== GET BY USER ==================

    public List<Order> getByUserId(int uid) {

        List<Order> list = new ArrayList<>();

        String sql = "SELECT * FROM Orders WHERE user_id = ? ORDER BY id DESC";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, uid);

            ResultSet rs = ps.executeQuery();



            while (rs.next()) {

                Order o = new Order();

                o.setId(rs.getInt("id"));

                o.setTotal(rs.getDouble("total"));

                o.setStatus(rs.getString("status"));



                User u = new User();

                u.setId(uid);

                o.setUser(u);



                list.add(o);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }



    // ================== CREATE ORDER (QUAN TRỌNG NHẤT) ==================

    public int create(Order o) {

        String sql = "INSERT INTO Orders(user_id, total, address, payment, status, note) VALUES(?,?,?,?,?,?)";



        try {

            connection.setAutoCommit(false); // ⚠️ transaction



            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            ps.setInt(1, o.getUser().getId());

            ps.setDouble(2, o.getTotal());

            ps.setString(3, o.getAddress());

            ps.setString(4, o.getPayment());

            ps.setString(5, o.getStatus());

            ps.setString(6, o.getNote());



            int check = ps.executeUpdate();



            if (check == 0) {

                connection.rollback();

                return -1;

            }



            ResultSet rs = ps.getGeneratedKeys();

            int orderId = -1;



            if (rs.next()) {

                orderId = rs.getInt(1);

            } else {

                connection.rollback();

                return -1;

            }



            // 👉 Nếu có OrderDetail thì insert ở đây

            // insertOrderDetails(orderId, o.getItems());



            connection.commit();

            return orderId;



        } catch (Exception e) {

            try {

                connection.rollback();

            } catch (Exception ex) {

                ex.printStackTrace();

            }

            e.printStackTrace();

        } finally {

            try {

                connection.setAutoCommit(true);

            } catch (Exception e) {

                e.printStackTrace();

            }

        }



        return -1;

    }



    // ================== UPDATE STATUS ==================

    public boolean updateStatus(int id, String status) {

        String sql = "UPDATE Orders SET status = ? WHERE id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setString(1, status);

            ps.setInt(2, id);

            return ps.executeUpdate() > 0;



        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;

    }



    // ================== DELETE ==================

    public boolean delete(int id) {

        String sql = "DELETE FROM Orders WHERE id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;



        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;

    }

}