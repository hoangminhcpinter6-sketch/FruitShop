package dal;



import model.Product;

import java.sql.*;

import java.util.ArrayList;

import java.util.List;



public class ProductDAO extends DBContext {



    // ================== EXTRACT ==================

    private Product extract(ResultSet rs) throws SQLException {

        Product p = new Product();



        p.setId(rs.getInt("id"));

        p.setName(rs.getString("name"));

        p.setPrice(rs.getDouble("price"));

        p.setImage(rs.getString("image"));

        p.setDiscount(rs.getInt("discount"));

        p.setSold(rs.getInt("sold"));

        p.setRating(rs.getDouble("rating"));

        p.setStock(rs.getInt("stock"));

        p.setDescription(rs.getString("description"));

        p.setColor(rs.getString("color"));



        Date d = rs.getDate("release_date");

        if (d != null) {

            p.setReleaseDate(d.toLocalDate());

        }



        return p;

    }



    // ================== FIND BY ID ==================

    public Product findById(int id) {

        String sql = "SELECT * FROM Products WHERE id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();



            if (rs.next()) {

                return extract(rs);

            }



        } catch (Exception e) {

            e.printStackTrace();

        }



        return null;

    }



    // ================== FIND ALL ==================

    public List<Product> findAll() {

        List<Product> list = new ArrayList<>();

        String sql = "SELECT * FROM Products ORDER BY id";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();



            while (rs.next()) {

                list.add(extract(rs));

            }



        } catch (Exception e) {

            e.printStackTrace();

        }



        return list;

    }



    // ================== INSERT ==================

    public int insert(Product p) {

        String sql = "INSERT INTO Products(name, price, image, discount, sold, release_date, rating, stock, description, color) "

                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";



        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {



            ps.setString(1, p.getName());

            ps.setDouble(2, p.getPrice());

            ps.setString(3, p.getImage());

            ps.setInt(4, p.getDiscount());

            ps.setInt(5, p.getSold());

            ps.setDate(6, p.getReleaseDate() != null ? Date.valueOf(p.getReleaseDate()) : null);

            ps.setDouble(7, p.getRating());

            ps.setInt(8, p.getStock());

            ps.setString(9, p.getDescription());

            ps.setString(10, p.getColor());



            int check = ps.executeUpdate();



            if (check > 0) {

                ResultSet rs = ps.getGeneratedKeys();

                if (rs.next()) {

                    return rs.getInt(1); // trả về product_id

                }

            }



        } catch (Exception e) {

            e.printStackTrace();

        }



        return -1;

    }



    // ================== UPDATE ==================

    public boolean update(Product p) {

        String sql = "UPDATE Products SET name=?, price=?, image=?, discount=?, sold=?, " +

                     "release_date=?, rating=?, stock=?, description=?, color=? WHERE id=?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {



            ps.setString(1, p.getName());

            ps.setDouble(2, p.getPrice());

            ps.setString(3, p.getImage());

            ps.setInt(4, p.getDiscount());

            ps.setInt(5, p.getSold());

            ps.setDate(6, p.getReleaseDate() != null ? Date.valueOf(p.getReleaseDate()) : null);

            ps.setDouble(7, p.getRating());

            ps.setInt(8, p.getStock());

            ps.setString(9, p.getDescription());

            ps.setString(10, p.getColor());

            ps.setInt(11, p.getId());



            return ps.executeUpdate() > 0;



        } catch (Exception e) {

            e.printStackTrace();

        }



        return false;

    }



    // ================== DELETE ==================

    public boolean delete(int id) {

        String sql = "DELETE FROM Products WHERE id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;



        } catch (Exception e) {

            e.printStackTrace();

        }



        return false;

    }



    // ================== SEARCH ==================

    public List<Product> search(String keyword) {

        List<Product> list = new ArrayList<>();



        if (keyword == null) keyword = "";



        String sql = "SELECT * FROM Products WHERE name LIKE ? OR description LIKE ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {



            String kw = "%" + keyword.trim() + "%";



            ps.setString(1, kw);

            ps.setString(2, kw);



            ResultSet rs = ps.executeQuery();



            while (rs.next()) {

                list.add(extract(rs));

            }



        } catch (Exception e) {

            e.printStackTrace();

        }



        return list;

    }



    // ================== FIND BY CATEGORY ==================

    public List<Product> findByCategory(int categoryId) {

        List<Product> list = new ArrayList<>();



        String sql = "SELECT p.* FROM Products p " +

                     "JOIN ProductCategory pc ON p.id = pc.product_id " +

                     "WHERE pc.category_id = ?";



        try (PreparedStatement ps = connection.prepareStatement(sql)) {



            ps.setInt(1, categoryId);



            ResultSet rs = ps.executeQuery();



            while (rs.next()) {

                list.add(extract(rs));

            }



        } catch (Exception e) {

            e.printStackTrace();

        }



        return list;

    }

}