 

package model;

import java.time.LocalDate;

import java.util.List;

 

public class Product {

    private int id;

    private String name;

    private double price;

    private String image;

    private int discount;

    private int sold;

    private LocalDate releaseDate;

    private double rating;

    private int stock;

    private String description;

    private String color;

    

    public Product() {}



    public Product(int id, String name, double price, String image, int discount, int sold, LocalDate releaseDate, double rating, int stock, String description, String color) {

        this.id = id;

        this.name = name;

        this.price = price;

        this.image = image;

        this.discount = discount;

        this.sold = sold;

        this.releaseDate = releaseDate;

        this.rating = rating;

        this.stock = stock;

        this.description = description;

        this.color = color;

    }



    public int getId() {

        return id;

    }



    public void setId(int id) {

        this.id = id;

    }



    public String getName() {

        return name;

    }



    public void setName(String name) {

        this.name = name;

    }



    public double getPrice() {

        return price;

    }



    public void setPrice(double price) {

        this.price = price;

    }



    public String getImage() {

        return image;

    }



    public void setImage(String image) {

        this.image = image;

    }



    public int getDiscount() {

        return discount;

    }



    public void setDiscount(int discount) {

        this.discount = discount;

    }



    public int getSold() {

        return sold;

    }



    public void setSold(int sold) {

        this.sold = sold;

    }



    public LocalDate getReleaseDate() {

        return releaseDate;

    }



    public void setReleaseDate(LocalDate releaseDate) {

        this.releaseDate = releaseDate;

    }



    public double getRating() {

        return rating;

    }



    public void setRating(double rating) {

        this.rating = rating;

    }



    public int getStock() {

        return stock;

    }



    public void setStock(int stock) {

        this.stock = stock;

    }



    public String getDescription() {

        return description;

    }



    public void setDescription(String description) {

        this.description = description;

    }



    public String getColor() {

        return color;

    }



    public void setColor(String color) {

        this.color = color;

    }

    

     public double getDiscountedPrice() {

        if (discount > 0) {

            return price * (1 - discount / 100.0);

        }

        return price;

    }



    public boolean isInStock() {

        return stock > 0;

    }



    public boolean hasDiscount() {

        return discount > 0;

    }



    public boolean isBestSeller() {

        return sold > 30;

    }



    public boolean isNew() {

        return releaseDate != null && releaseDate.isAfter(LocalDate.now().minusDays(30));

    }

}

