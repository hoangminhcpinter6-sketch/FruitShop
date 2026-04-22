package dal;



import model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;



public class UserDAO extends DBContext {



    public User authenticate(String username, String password) {

        String sql = "SELECT * FROM Users WHERE username = ? AND password = ?";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, username);

            ps.setString(2, password);



            ResultSet rs = ps.executeQuery();



            if (rs.next()) {

                return extractUser(rs);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return null;

    }



    public boolean register(User u) {

        String sql = "INSERT INTO Users (username, password, fullname, email, phone, role, status) "

                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);



            ps.setString(1, u.getUsername());

            ps.setString(2, u.getPassword());

            ps.setString(3, u.getFullname());

            ps.setString(4, u.getEmail());

            ps.setString(5, u.getPhone());

            ps.setString(6, u.getRole());

            ps.setString(7, u.getStatus());



            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;

    }



    public User getById(int id) {

        String sql = "SELECT * FROM Users WHERE id = ?";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, id);



            ResultSet rs = ps.executeQuery();



            if (rs.next()) {

                return extractUser(rs);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return null;

    }



    public List<User> getAll() {

        List<User> list = new ArrayList<>();

        String sql = "SELECT * FROM Users";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();



            while (rs.next()) {

                list.add(extractUser(rs));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }



    public boolean update(User u) {

        String sql = "UPDATE Users SET fullname=?, email=?, phone=?, role=?, status=? WHERE id=?";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);



            ps.setString(1, u.getFullname());

            ps.setString(2, u.getEmail());

            ps.setString(3, u.getPhone());

            ps.setString(4, u.getRole());

            ps.setString(5, u.getStatus());

            ps.setInt(6, u.getId());



            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;

    }



    public boolean delete(int id) {

        String sql = "DELETE FROM Users WHERE id = ?";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, id);



            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;

    }



    public User getByUsername(String username) {

        String sql = "SELECT * FROM Users WHERE username = ?";



        try {

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setString(1, username);



            ResultSet rs = ps.executeQuery();



            if (rs.next()) {

                return extractUser(rs);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return null;

    }



    // helper giống style StudentDAO (QUAN TRỌNG)

    private User extractUser(ResultSet rs) throws SQLException {

        User u = new User();



        u.setId(rs.getInt("id"));

        u.setUsername(rs.getString("username"));

        u.setPassword(rs.getString("password"));

        u.setFullname(rs.getString("fullname"));

        u.setEmail(rs.getString("email"));

        u.setPhone(rs.getString("phone"));

        

        

        u.setRole(rs.getString("role"));

        u.setStatus(rs.getString("status"));



        Timestamp ts = rs.getTimestamp("created_date");

        if (ts != null) {

            u.setCreatedDate(ts.toLocalDateTime());

        }



        return u;

    }

    public boolean updatePassword(int id, String password) {

    String sql = "UPDATE Users SET password = ? WHERE id = ?";



    try {

        PreparedStatement ps = connection.prepareStatement(sql);

        ps.setString(1, password);

        ps.setInt(2, id);



        return ps.executeUpdate() > 0;

    } catch (Exception e) {

        e.printStackTrace();

    }

    return false;

}

    

    public User getByEmail(String email) {

    String sql = "SELECT * FROM Users WHERE email = ?";



    try {

        PreparedStatement ps = connection.prepareStatement(sql);

        ps.setString(1, email);



        ResultSet rs = ps.executeQuery();



        if (rs.next()) {

            return extractUser(rs);

        }



    } catch (Exception e) {

        e.printStackTrace();

    }



    return null;

}

}