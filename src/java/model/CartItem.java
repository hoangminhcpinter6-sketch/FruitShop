package model;

import java.time.LocalDateTime;

public class CartItem {

    private int id;
    private int cartId;
    private Product product;
    private int quantity;

    private double unitPrice;
    private double discountAmount;
    private double subtotal;

    private LocalDateTime createdDate;
    private LocalDateTime updatedDate;

    public CartItem() {}

    public CartItem(int cartId, Product product, int quantity) {
        this.cartId = cartId;
        this.product = product;
        this.quantity = quantity;

        initFromProduct();
    }

    // ================= CORE LOGIC =================

    private void initFromProduct() {
        if (product == null) return;

        this.unitPrice = product.getPrice();
        this.discountAmount = product.getPrice() - product.getDiscountedPrice();
        recalc();

        this.createdDate = LocalDateTime.now();
        this.updatedDate = LocalDateTime.now();
    }

    public void recalc() {
        this.subtotal = (unitPrice - discountAmount) * quantity;
    }

    public void updateFromProduct() {
        if (product == null) return;

        this.unitPrice = product.getPrice();
        this.discountAmount = product.getPrice() - product.getDiscountedPrice();
        this.updatedDate = LocalDateTime.now();
        recalc();
    }

    // ================= GETTERS / SETTERS =================

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCartId() { return cartId; }
    public void setCartId(int cartId) { this.cartId = cartId; }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { 
        this.product = product;
        updateFromProduct();
    }

    public int getQuantity() { return quantity; }

    public void setQuantity(int quantity) { 
        this.quantity = quantity;
        this.updatedDate = LocalDateTime.now();
        recalc();
    }

    public double getUnitPrice() { return unitPrice; }
    public double getDiscountAmount() { return discountAmount; }
    public double getSubtotal() { return subtotal; }

    public void setUnitPrice(double unitPrice) { 
        this.unitPrice = unitPrice;
        recalc();
    }

    public void setDiscountAmount(double discountAmount) { 
        this.discountAmount = discountAmount;
        recalc();
    }
   // public void setSubtotal(double subtotal) { this.subtotal = subtotal; }
    public LocalDateTime getCreatedDate() { return createdDate; }

    public void setCreatedDate(LocalDateTime createdDate) { 
        this.createdDate = createdDate;
    }

    public LocalDateTime getUpdatedDate() { return updatedDate; }

    public void setUpdatedDate(LocalDateTime updatedDate) { 
        this.updatedDate = updatedDate;
    }

    // ================= UTIL =================

    public double getOriginalSubtotal() {
        return unitPrice * quantity;
    }

    public double getTotalDiscount() {
        return discountAmount * quantity;
    }
}