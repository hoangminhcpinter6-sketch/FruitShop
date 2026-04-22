 package model;

 

import java.time.LocalDateTime;

import java.util.List;



public class Order {

    private int id;

    private User user;

    private double total;

    private String address;

    private String payment;

    private String status;

    private String note;

    private LocalDateTime orderDate;

    

    public Order() {}



    public Order(int id, User user, double total, String address, String payment, String status, String note, LocalDateTime orderDate) {

        this.id = id;

        this.user = user;

        this.total = total;

        this.address = address;

        this.payment = payment;

        this.status = status;

        this.note = note;

        this.orderDate = orderDate;

    }



    public int getId() {

        return id;

    }



    public void setId(int id) {

        this.id = id;

    }



    public User getUser() {

        return user;

    }



    public void setUser(User user) {

        this.user = user;

    }



    public double getTotal() {

        return total;

    }



    public void setTotal(double total) {

        this.total = total;

    }



    public String getAddress() {

        return address;

    }



    public void setAddress(String address) {

        this.address = address;

    }



    public String getPayment() {

        return payment;

    }



    public void setPayment(String payment) {

        this.payment = payment;

    }



    public String getStatus() {

        return status;

    }



    public void setStatus(String status) {

        this.status = status;

    }



    public String getNote() {

        return note;

    }



    public void setNote(String note) {

        this.note = note;

    }



    public LocalDateTime getOrderDate() {

        return orderDate;

    }



    public void setOrderDate(LocalDateTime orderDate) {

        this.orderDate = orderDate;

    }

    public boolean isPending() {

    return "Đang xử lý".equals(status);

}



public boolean isShipping() {

    return "Đang giao".equals(status);

}



public boolean isDelivered() {

    return "Đã giao".equals(status);

}



public boolean isCancelled() {

    return "Đã huỷ".equals(status);

}

public String getStatusDisplay() {

    switch (status) {

        case "Đang xử lý": return "Chờ xử lý";

        case "Đang giao": return "Đang giao";

        case "Đã giao": return "Đã giao";

        case "Đã huỷ": return "Đã huỷ";

        default: return status;

    }

} 

public String getPaymentDisplay() {

    switch (payment) {

        case "COD": return "Thanh toán khi nhận hàng";

        case "Bank": return "Chuyển khoản";

        case "Wallet": return "Ví điện tử";

        default: return payment;

    }

}

}

  

