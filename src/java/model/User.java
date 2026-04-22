 



package model;



import java.time.LocalDateTime;



import java.util.List;



 



public class User {



    private int id;



    private String username;



    private String password;



    private String fullname;



    private String email;



    private String phone;



    private String role;



    private String status;



    private LocalDateTime createdDate;







    



    public User() {}



    



    public User(int id, String username, String password, String fullname, String email, String phone, String role, String status, LocalDateTime createdDate) {



        this.id = id;



        this.username = username;



        this.password = password;



        this.fullname = fullname;



        this.email = email;



        this.phone = phone;



        this.role = role;



        this.status = status;



        this.createdDate = createdDate;



    }







    public int getId() {



        return id;



    }







    public void setId(int id) {



        this.id = id;



    }







    public String getUsername() {



        return username;



    }







    public void setUsername(String username) {



        this.username = username;



    }







    public String getPassword() {



        return password;



    }







    public void setPassword(String password) {



        this.password = password;



    }







    public String getFullname() {



        return fullname;



    }







    public void setFullname(String fullname) {



        this.fullname = fullname;



    }







    public String getEmail() {



        return email;



    }







    public void setEmail(String email) {



        this.email = email;



    }







    public String getPhone() {



        return phone;



    }







    public void setPhone(String phone) {



        this.phone = phone;



    }





    public String getRole() {

        return role;

    }





    public void setRole(String role) {

        this.role = role;



    }







    public String getStatus() {



        return status;



    }







    public void setStatus(String status) {



        this.status = status;



    }







    public LocalDateTime getCreatedDate() {



        return createdDate;



    }







    public void setCreatedDate(LocalDateTime createdDate) {



        this.createdDate = createdDate;
    }

    public String getFormattedCreatedDate() {
        if (createdDate != null) {
            java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
            return createdDate.format(formatter);
        }
        return "";
    }



    



    public boolean isAdmin() { return "admin".equals(role); }



    public boolean isActive() { return "active".equals(status); }



    public boolean isBlocked() { return "blocked".equals(status); }



    



}



