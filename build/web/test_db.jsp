<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, dal.DBContext" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Test</title>
</head>
<body>
    <h1>Database Connection Test</h1>
    <%
    try {
        DBContext db = new DBContext();
        Connection conn = db.connection;
        
        if (conn != null && !conn.isClosed()) {
            out.println("<p style='color: green;'>Database connection: SUCCESS</p>");
            
            // Test if Products table exists and has data
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM Products");
            if (rs.next()) {
                int count = rs.getInt("count");
                out.println("<p>Products table contains: " + count + " records</p>");
                
                if (count > 0) {
                    // Show first few products
                    ResultSet products = stmt.executeQuery("SELECT TOP 3 id, name, price FROM Products");
                    out.println("<h3>Sample Products:</h3><ul>");
                    while (products.next()) {
                        out.println("<li>ID: " + products.getInt("id") + 
                                   ", Name: " + products.getString("name") + 
                                   ", Price: " + products.getDouble("price") + "</li>");
                    }
                    out.println("</ul>");
                    products.close();
                }
            }
            rs.close();
            stmt.close();
        } else {
            out.println("<p style='color: red;'>Database connection: FAILED</p>");
        }
    } catch (Exception e) {
        out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
    %>
</body>
</html>
